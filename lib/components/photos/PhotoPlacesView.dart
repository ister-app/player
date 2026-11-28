import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:player/components/ArtworkImage.dart';
import 'package:player/components/QueryErrorView.dart';
import 'package:player/components/TvFocusable.dart';
import 'package:player/graphql/photoQueries.graphql.dart';
import 'package:player/graphql/schema.graphql.dart';
import 'package:player/utils/photos/PhotoService.dart';
import 'package:player/utils/photos/PhotoUrls.dart';

import 'PhotoAlbumsView.dart';
import 'PhotoUi.dart';

/// The side of a cluster cell in degrees at a zoom level. Mirrors the server's
/// `PhotoQueryService.clusters`, so the bounds asked for when a marker is
/// tapped are exactly the cell the marker stands for.
double photoClusterCell(int zoom) => 360.0 / math.pow(2, zoom.clamp(0, 22)) / 4.0;

/// The bounds of the cluster cell a point falls in.
({double south, double west, double north, double east}) photoClusterBounds(
    double latitude, double longitude, int zoom) {
  final cell = photoClusterCell(zoom);
  final south = (latitude / cell).floorToDouble() * cell;
  final west = (longitude / cell).floorToDouble() * cell;
  return (south: south, west: west, north: south + cell, east: west + cell);
}

/// Where the photos were taken: a map with a marker per cluster (when the
/// server names a tile source) and the list of places (when it has a
/// geocoder). Either part is simply absent when its half is not configured.
class PhotoPlacesView extends StatefulWidget {
  const PhotoPlacesView({super.key, required this.serverName, required this.config, this.service});

  final String serverName;
  final Query$photoConfig$photoConfig config;
  final PhotoService? service;

  @override
  State<PhotoPlacesView> createState() => _PhotoPlacesViewState();
}

class _PhotoPlacesViewState extends State<PhotoPlacesView> {
  late final PhotoService _service = widget.service ?? PhotoService.instance;
  late Future<List<Query$photoPlaces$photoPlaces>> _places;
  List<Query$photoMapClusters$photoMapClusters> _clusters = const [];
  int _clusterZoom = 2;
  Timer? _debounce;

  static final _everything = Input$PhotoFilterInput(scope: Enum$PhotoScope.ALL);

  @override
  void initState() {
    super.initState();
    _places = widget.config.placesEnabled ? _service.places(widget.serverName, _everything) : Future.value(const []);
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  void _cameraMoved(MapCamera camera) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () => _loadClusters(camera));
  }

  Future<void> _loadClusters(MapCamera camera) async {
    final bounds = camera.visibleBounds;
    final zoom = camera.zoom.round();
    try {
      final clusters = await _service.clusters(
        widget.serverName,
        Input$PhotoFilterInput(
          scope: Enum$PhotoScope.ALL,
          south: bounds.south,
          west: bounds.west,
          north: bounds.north,
          east: bounds.east,
        ),
        zoom,
      );
      if (mounted) {
        setState(() {
          _clusters = clusters;
          _clusterZoom = zoom;
        });
      }
    } catch (_) {
      // The map keeps the markers it had; panning again asks again.
    }
  }

  void _openCluster(Query$photoMapClusters$photoMapClusters cluster) {
    final loc = photoLoc(context);
    final bounds = photoClusterBounds(cluster.latitude, cluster.longitude, _clusterZoom);
    pushPhotoPage(
      context,
      PhotoGridPage(
        serverName: widget.serverName,
        title: loc.photosPhotoCount(cluster.count),
        filter: Input$PhotoFilterInput(
          scope: Enum$PhotoScope.ALL,
          south: bounds.south,
          west: bounds.west,
          north: bounds.north,
          east: bounds.east,
        ),
        service: _service,
      ),
    );
  }

  void _openPlace(Query$photoPlaces$photoPlaces entry) {
    pushPhotoPage(
      context,
      PhotoGridPage(
        serverName: widget.serverName,
        title: entry.place.name,
        filter: Input$PhotoFilterInput(scope: Enum$PhotoScope.ALL, placeId: entry.place.id),
        service: _service,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tileUrl = widget.config.mapTileUrl;
    final list = widget.config.placesEnabled ? _placesList(context) : null;
    if (tileUrl == null) return list ?? const SizedBox.shrink();
    final map = _map(context, tileUrl);
    if (list == null) return map;
    return LayoutBuilder(
      builder: (context, constraints) => constraints.maxWidth > 900
          ? Row(children: [Expanded(flex: 3, child: map), SizedBox(width: 340, child: list)])
          : Column(children: [SizedBox(height: constraints.maxHeight * 0.45, child: map), Expanded(child: list)]),
    );
  }

  Widget _map(BuildContext context, String tileUrl) {
    final theme = Theme.of(context);
    return FlutterMap(
      key: const ValueKey('photo-map'),
      options: MapOptions(
        initialCenter: const LatLng(30, 10),
        initialZoom: 2,
        minZoom: 1,
        maxZoom: 18,
        onMapReady: () {},
        onPositionChanged: (camera, _) => _cameraMoved(camera),
      ),
      children: [
        TileLayer(urlTemplate: tileUrl, userAgentPackageName: 'app.ister.player'),
        MarkerLayer(
          markers: [
            for (final cluster in _clusters)
              Marker(
                point: LatLng(cluster.latitude, cluster.longitude),
                width: 56,
                height: 56,
                child: GestureDetector(
                  onTap: () => _openCluster(cluster),
                  child: _ClusterMarker(cluster: cluster, serverName: widget.serverName, theme: theme),
                ),
              ),
          ],
        ),
        if ((widget.config.mapAttribution ?? '').isNotEmpty)
          SimpleAttributionWidget(source: Text(widget.config.mapAttribution!)),
      ],
    );
  }

  Widget _placesList(BuildContext context) {
    final loc = photoLoc(context);
    return FutureBuilder<List<Query$photoPlaces$photoPlaces>>(
      future: _places,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return QueryErrorView(
            exception: snapshot.error,
            onRetry: () => setState(() => _places = _service.places(widget.serverName, _everything)),
          );
        }
        final places = snapshot.data;
        if (places == null) return const Center(child: CircularProgressIndicator());
        if (places.isEmpty) {
          return PhotoEmptyState(icon: Icons.place_outlined, title: loc.photosNoPlaces, hint: loc.photosNoPlacesHint);
        }
        return ListView.builder(
          key: const ValueKey('photo-places'),
          itemCount: places.length,
          itemBuilder: (context, index) {
            final entry = places[index];
            final cover = entry.cover;
            final region = [entry.place.state, entry.place.country]
                .whereType<String>()
                .where((part) => part != entry.place.name)
                .toSet()
                .join(', ');
            return TvFocusable(
              onTap: () => _openPlace(entry),
              child: ListTile(
                key: ValueKey('photo-place-${entry.place.id}'),
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: SizedBox.square(
                    dimension: 48,
                    child: cover == null
                        ? const Icon(Icons.place_outlined)
                        : ArtworkImage(
                            url: PhotoUrls.thumb(cover, widget.serverName),
                            logicalWidth: 48,
                            fit: BoxFit.cover,
                            errorBuilder: (_) => const Icon(Icons.place_outlined),
                          ),
                  ),
                ),
                title: Text(entry.place.name),
                subtitle: Text(region.isEmpty
                    ? loc.photosPhotoCount(entry.count)
                    : '$region · ${loc.photosPhotoCount(entry.count)}'),
                onTap: () => _openPlace(entry),
              ),
            );
          },
        );
      },
    );
  }
}

class _ClusterMarker extends StatelessWidget {
  const _ClusterMarker({required this.cluster, required this.serverName, required this.theme});

  final Query$photoMapClusters$photoMapClusters cluster;
  final String serverName;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    final sample = cluster.sample;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 2),
            boxShadow: const [BoxShadow(blurRadius: 4, color: Colors.black38)],
          ),
          child: ClipOval(
            child: SizedBox.square(
              dimension: 52,
              child: sample == null
                  ? ColoredBox(color: theme.colorScheme.primary)
                  : ArtworkImage(
                      url: PhotoUrls.thumb(sample, serverName),
                      logicalWidth: 52,
                      fit: BoxFit.cover,
                      errorBuilder: (_) => ColoredBox(color: theme.colorScheme.primary),
                    ),
            ),
          ),
        ),
        if (cluster.count > 1)
          Positioned(
            right: -4,
            top: -4,
            child: DecoratedBox(
              decoration: BoxDecoration(color: theme.colorScheme.primary, borderRadius: BorderRadius.circular(10)),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                child: Text(
                  cluster.count > 999 ? '999+' : '${cluster.count}',
                  style: TextStyle(color: theme.colorScheme.onPrimary, fontSize: 11, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
