import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:player/l10n/app_localizations.dart';

/// The localizations, with English as the fallback where no delegate is
/// mounted (widget tests that pump a bare widget).
AppLocalizations photoLoc(BuildContext context) =>
    AppLocalizations.of(context) ?? lookupAppLocalizations(const Locale('en'));

/// Opens a photo sub-page. These pages are pushed as plain routes rather than
/// declared in the router: they are reached from a list that is already on
/// screen and carry state (a loaded timeline, a selection) that a URL could
/// not rebuild. [fullscreen] goes on the root navigator, over the bottom
/// navigation and the mini player — the viewer.
Future<T?> pushPhotoPage<T>(BuildContext context, Widget page, {bool fullscreen = false}) {
  return Navigator.of(context, rootNavigator: fullscreen)
      .push<T>(MaterialPageRoute<T>(builder: (_) => page));
}

/// `yyyy-MM` as "May 2024" in the app's language.
String photoMonthLabel(BuildContext context, String month) {
  final date = DateTime(int.parse(month.substring(0, 4)), int.parse(month.substring(5, 7)));
  return DateFormat.yMMMM(Localizations.maybeLocaleOf(context)?.toLanguageTag()).format(date);
}

/// A photo's `takenAt` (local date-time, no zone) as "1 May 2024, 12:00".
String photoDateLabel(BuildContext context, String takenAt) {
  final date = DateTime.tryParse(takenAt);
  if (date == null) return takenAt;
  final tag = Localizations.maybeLocaleOf(context)?.toLanguageTag();
  return '${DateFormat.yMMMMd(tag).format(date)}, ${DateFormat.Hm(tag).format(date)}';
}

String photoBytesLabel(num bytes) {
  const units = ['B', 'kB', 'MB', 'GB', 'TB'];
  var value = bytes.toDouble();
  var unit = 0;
  while (value >= 1000 && unit < units.length - 1) {
    value /= 1000;
    unit++;
  }
  return unit == 0 ? '${value.round()} B' : '${value.toStringAsFixed(value >= 100 ? 0 : 1)} ${units[unit]}';
}

/// `75000` → "1:15".
String photoDurationLabel(num milliseconds) {
  final total = (milliseconds / 1000).round();
  final hours = total ~/ 3600;
  final minutes = (total % 3600) ~/ 60;
  final seconds = (total % 60).toString().padLeft(2, '0');
  return hours > 0
      ? '$hours:${minutes.toString().padLeft(2, '0')}:$seconds'
      : '$minutes:$seconds';
}

void showPhotoSnack(BuildContext context, String message) {
  ScaffoldMessenger.maybeOf(context)
    ?..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}

/// Asks a yes/no question; true only on the confirming button.
Future<bool> confirmPhotoAction(
  BuildContext context, {
  required String title,
  String? body,
  required String confirmLabel,
  bool destructive = false,
}) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(title),
      content: body == null ? null : Text(body),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(false),
          child: Text(MaterialLocalizations.of(dialogContext).cancelButtonLabel),
        ),
        FilledButton(
          key: const ValueKey('photo-confirm'),
          style: destructive
              ? FilledButton.styleFrom(
                  backgroundColor: Theme.of(dialogContext).colorScheme.error,
                  foregroundColor: Theme.of(dialogContext).colorScheme.onError)
              : null,
          onPressed: () => Navigator.of(dialogContext).pop(true),
          child: Text(confirmLabel),
        ),
      ],
    ),
  );
  return result ?? false;
}

/// The centered "nothing here" of a photo list.
class PhotoEmptyState extends StatelessWidget {
  const PhotoEmptyState({super.key, required this.icon, required this.title, this.hint, this.action});

  final IconData icon;
  final String title;
  final String? hint;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 56, color: theme.colorScheme.onSurfaceVariant),
            const SizedBox(height: 16),
            Text(title, style: theme.textTheme.titleMedium, textAlign: TextAlign.center),
            if (hint != null) ...[
              const SizedBox(height: 8),
              Text(hint!,
                  style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                  textAlign: TextAlign.center),
            ],
            if (action != null) ...[const SizedBox(height: 20), action!],
          ],
        ),
      ),
    );
  }
}
