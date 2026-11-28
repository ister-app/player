import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:player/graphql/fragmentPhoto.graphql.dart';
import 'package:player/graphql/schema.graphql.dart';

import 'PhotoService.dart';

/// An ordered run of photos the viewer pages through. It can grow while the
/// viewer is open: a timeline loads the next month when the viewer nears the
/// end of what is there.
abstract class PhotoSequence implements Listenable {
  List<Fragment$fragmentPhoto> get photos;

  /// Called by the viewer for the photo it shows, so the sequence can fetch
  /// what lies just beyond it.
  void ensureAround(int index);
}

/// A fixed list: the photos of a place, a search result.
class StaticPhotoSequence extends ChangeNotifier implements PhotoSequence {
  StaticPhotoSequence(List<Fragment$fragmentPhoto> photos) : _photos = List.of(photos);

  List<Fragment$fragmentPhoto> _photos;

  @override
  List<Fragment$fragmentPhoto> get photos => _photos;

  @override
  void ensureAround(int index) {}

  void remove(Set<String> ids) {
    _photos = _photos.where((p) => !ids.contains(p.id)).toList();
    notifyListeners();
  }
}

/// One month of a timeline and how many photos it holds.
@immutable
class PhotoBucket {
  const PhotoBucket(this.month, this.count);

  /// `yyyy-MM`
  final String month;
  final int count;

  int get year => int.parse(month.substring(0, 4));

  int get monthOfYear => int.parse(month.substring(5, 7));
}

/// A timeline: the month buckets of a filter, and the photos of the months
/// that were scrolled into view.
///
/// The buckets come first and are cheap — a count per month — which is what
/// lets the grid reserve the exact height of every month before a single photo
/// of it is loaded. Months are then fetched one at a time, on demand.
class PhotoTimelineController extends ChangeNotifier implements PhotoSequence {
  PhotoTimelineController({
    required this.serverName,
    this._filter,
    PhotoService? service,
  }) : _service = service ?? PhotoService.instance;

  final String serverName;
  final PhotoService _service;
  Input$PhotoFilterInput? _filter;

  List<PhotoBucket> _buckets = const [];
  final Map<String, List<Fragment$fragmentPhoto>> _months = {};
  final Set<String> _loadingMonths = {};
  final Set<String> _failedMonths = {};
  List<Fragment$fragmentPhoto>? _flat;
  bool _loading = false;
  bool _loaded = false;
  Object? _error;
  bool _disposed = false;

  /// Every load carries the generation it started in; an answer that arrives
  /// after a refresh or a filter change belongs to a list that is gone.
  int _generation = 0;

  final Set<String> _selection = {};

  Input$PhotoFilterInput? get filter => _filter;

  List<PhotoBucket> get buckets => _buckets;

  /// True until the buckets arrived for the first time.
  bool get loading => _loading && !_loaded;

  bool get loaded => _loaded;

  /// The failure of the bucket query; a month that fails is retried when it
  /// scrolls into view again ([monthFailed]).
  Object? get error => _error;

  int get total => _buckets.fold(0, (sum, bucket) => sum + bucket.count);

  bool get isEmpty => _loaded && _buckets.isEmpty;

  Set<String> get selection => _selection;

  bool get selecting => _selection.isNotEmpty;

  List<Fragment$fragmentPhoto>? photosOf(String month) => _months[month];

  bool monthFailed(String month) => _failedMonths.contains(month);

  set filter(Input$PhotoFilterInput? value) {
    _filter = value;
    refresh();
  }

  /// Loads the buckets and the newest month. Safe to call again: it starts
  /// over, which is also what a pull-to-refresh does.
  Future<void> load() => refresh();

  Future<void> refresh() async {
    final generation = ++_generation;
    _loading = true;
    _error = null;
    _notify();
    try {
      final result = await _service.buckets(serverName, _filter);
      if (generation != _generation) return;
      _buckets = [for (final b in result) PhotoBucket(b.month, b.count)];
      // What was loaded is thrown away with the old buckets: a month that
      // gained or lost a photo must not show its stale list under a new count.
      _months.clear();
      _loadingMonths.clear();
      _failedMonths.clear();
      _flat = null;
      _selection.clear();
      _loaded = true;
    } catch (e) {
      if (generation != _generation) return;
      _error = e;
    } finally {
      if (generation == _generation) {
        _loading = false;
        _notify();
      }
    }
    if (_buckets.isNotEmpty && generation == _generation) {
      await ensureMonth(_buckets.first.month);
    }
  }

  /// Fetches a month unless it is there or on its way.
  Future<void> ensureMonth(String month) async {
    if (_months.containsKey(month) || _loadingMonths.contains(month)) return;
    final generation = _generation;
    _loadingMonths.add(month);
    _failedMonths.remove(month);
    try {
      final photos = await _service.month(serverName, _filter, month);
      if (generation != _generation) return;
      _months[month] = photos;
      _flat = null;
      // The count was taken a moment before the list: keep the two in step so
      // the grid never reserves room for photos that are not there.
      final index = _buckets.indexWhere((b) => b.month == month);
      if (index >= 0 && _buckets[index].count != photos.length) {
        _replaceBucket(index, photos.length);
      }
    } catch (_) {
      if (generation != _generation) return;
      _failedMonths.add(month);
    } finally {
      if (generation == _generation) {
        _loadingMonths.remove(month);
        _notify();
      }
    }
  }

  // ---- PhotoSequence -------------------------------------------------------------

  /// The loaded photos in timeline order. Months that were skipped over (a
  /// jump to a date) are simply not in it yet.
  @override
  List<Fragment$fragmentPhoto> get photos => _flat ??= [
        for (final bucket in _buckets) ...?_months[bucket.month],
      ];

  @override
  void ensureAround(int index) {
    final list = photos;
    if (index < 0 || index >= list.length) return;
    final month = list[index].takenAt.substring(0, 7);
    final at = _buckets.indexWhere((b) => b.month == month);
    if (at < 0) return;
    // Near either end of its month: have the neighbouring month ready.
    final inMonth = _months[month] ?? const [];
    final position = inMonth.indexWhere((p) => p.id == list[index].id);
    if (position >= inMonth.length - 6 && at + 1 < _buckets.length) {
      ensureMonth(_buckets[at + 1].month);
    }
    if (position <= 5 && at > 0) {
      ensureMonth(_buckets[at - 1].month);
    }
  }

  // ---- selection -----------------------------------------------------------------

  bool isSelected(String id) => _selection.contains(id);

  void toggleSelection(String id) {
    if (!_selection.remove(id)) _selection.add(id);
    _notify();
  }

  void selectMonth(String month) {
    final photos = _months[month];
    if (photos == null) return;
    final ids = photos.map((p) => p.id);
    if (ids.every(_selection.contains)) {
      _selection.removeAll(ids);
    } else {
      _selection.addAll(ids);
    }
    _notify();
  }

  void clearSelection() {
    if (_selection.isEmpty) return;
    _selection.clear();
    _notify();
  }

  List<Fragment$fragmentPhoto> get selectedPhotos =>
      photos.where((p) => _selection.contains(p.id)).toList();

  // ---- local changes -------------------------------------------------------------

  /// Takes photos out of the list at once (trashed, removed from the album):
  /// the mutation has been sent, and waiting for a reload would leave them
  /// selectable for a second.
  void removePhotos(Set<String> ids) {
    if (ids.isEmpty) return;
    for (final entry in _months.entries.toList()) {
      final kept = entry.value.where((p) => !ids.contains(p.id)).toList();
      if (kept.length == entry.value.length) continue;
      _months[entry.key] = kept;
      final index = _buckets.indexWhere((b) => b.month == entry.key);
      if (index >= 0) _replaceBucket(index, kept.length);
    }
    _buckets = _buckets.where((b) => b.count > 0).toList();
    _selection.removeAll(ids);
    _flat = null;
    _notify();
  }

  void setFavorite(Set<String> ids, bool favorite) {
    for (final entry in _months.entries.toList()) {
      if (!entry.value.any((p) => ids.contains(p.id))) continue;
      _months[entry.key] = [
        for (final p in entry.value)
          ids.contains(p.id) ? p.copyWith(favorite: favorite) : p,
      ];
    }
    _flat = null;
    _notify();
  }

  void _replaceBucket(int index, int count) {
    _buckets = List.of(_buckets)..[index] = PhotoBucket(_buckets[index].month, math.max(0, count));
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
