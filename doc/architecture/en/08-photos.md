---
description: How the player implements photo libraries — the bucketed timeline and its controller, the viewer, the upload client, the camera-roll backup engine and its background entry point, and offline photos.
---

# Photos

Code: `lib/utils/photos/` (no widgets), `lib/components/photos/` (screens). A PHOTO library
replaces the whole browse body of `ShowHomePage` with `PhotoLibraryView`; the sub-pages (album,
place, trash, viewer) are pushed as plain routes because they carry state a URL could not rebuild.

## Data flow

`PhotoService` wraps the GraphQL operations and fetches everything **`noCache`**: a timeline month
is thousands of rows, and writing those into the normalized, disk-backed GraphQL cache would cost
a deep compare of every watched query per write for entities no other page reads. Its `revision`
notifier is how lists learn that something changed elsewhere (an upload finished, a photo was
trashed); nothing is pushed by the server.

## Timeline

The server answers two questions: a count per month (`photoTimelineBuckets`) and the photos of one
month (`photoTimeline`). `PhotoTimelineController` holds the buckets and the months loaded so far;
`PhotoTimelineView` renders one sliver grid per month whose child count is the bucket's count.
That makes the scroll extent exact before a single photo is loaded, so the scrollbar can be
dragged anywhere and `PhotoGridLayout` (pure) can turn "March 2019" into an offset. A month is
requested when one of its placeholder tiles is first built — debounced, and only the last three
asked for, so a drag across ten years fetches where it stops.

Loads carry a generation: an answer that arrives after a refresh belongs to a list that is gone.

`PhotoBrowser` adds selection and the actions around one timeline; the same widget shows the
library, a folder, an album, a place, the favourites and the trash, which differ only in their
`PhotoFilterInput` and `PhotoViewerContext`.

## Tiles and pointers

`TvFocusable` only maps the remote's keys — a tile must handle pointers itself. `PhotoTile` does
so with a `GestureDetector` (tap, long press, and a secondary tap that selects on the desktop).

## Viewer

`PhotoViewerPage` pages through a `PhotoSequence` — the timeline controller itself, which loads
the neighbouring month when the viewer nears the end of one. A page paints in steps: blur-hash,
the grid's thumbnail (already cached), the preview; zooming in adds `/photo/{id}/full`.
A video or a live photo's clip plays on a `Player` of its own (`PhotoVideoPlayer`), not through
`MediaPlayerHandler`: it is no queue item and must not take over the mini player or the OS media
controls.

Thumbnails go through `ArtworkImage`; `ArtworkSizing.sizedUrl` recognises `/photo/{id}/thumb` and
appends the same width buckets as for artwork.

## Uploads

`PhotoUploadApi` is the client of `/photo-upload`: `upload()` hashes the source, creates the
upload, sends chunks from wherever the server says it is (a 409 names the offset), retries
transient failures and completes. A `PhotoUploadSource` only has to open a byte range, so a picked
file (`pickAndUploadPhotos`, every platform) and a camera-roll item are the same thing to it.

## Phone backup

Android and iOS only (`PhotoBackupService.supported`).

- `PhotoBackupEngine` is one pass: what the `PhotoBackupIndex` does not know is hashed, the server
  is asked which of it it already has (`check`), the rest is uploaded and written down. It knows
  nothing of widgets, permissions or schedules, and is tested against an in-memory server.
- `DevicePhotoLibrary` hides `photo_manager`; a live photo yields two sources, the clip named
  after the still so the server pairs them.
- `PhotoBackupService` runs the engine while the app is open (login token) and schedules
  `photoBackupDispatcher` through `workmanager` — a periodic WorkManager job on Android, a
  BGProcessingTask on iOS (registered in `AppDelegate`, listed in `Info.plist`). The background
  isolate has no login; it uses the device's **backup token**, fetched when the backup is
  switched on, which opens the upload endpoints and nothing else.
- **Free up space** asks the server (`verify`) about every candidate right before deleting; the
  local index only narrows down what to ask about. An item edited since its backup has a new
  modification time and is not a candidate.

## Offline

`PhotoOfflineStore` keeps the server's preview of chosen photos with a small manifest per server —
deliberately not a `DownloadEntry` per photo, since the download manifest is rewritten whole on
every change.
