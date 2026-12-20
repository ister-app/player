import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:player/utils/PlaybackPreferences.dart';
import 'package:player/utils/playback/AudioPassthrough.dart';

import '../components/SettingsSection.dart';
import '../l10n/app_localizations.dart';

@RoutePage()
class ServerSettingsPlaybackPage extends StatefulWidget {
  const ServerSettingsPlaybackPage({
    super.key,
    @PathParam.inherit('serverName') required this.serverName,
  });

  final String serverName;

  @override
  State<ServerSettingsPlaybackPage> createState() =>
      _ServerSettingsPlaybackPageState();
}

class _ServerSettingsPlaybackPageState
    extends State<ServerSettingsPlaybackPage> {
  bool _directPlay = true;
  bool _transcode = false;
  bool _autoSkipIntro = false;
  int? _maxVideoHeight;
  late Future<void> _preferencesFuture;

  @override
  void initState() {
    super.initState();
    _preferencesFuture = _loadPreferences();
    unawaited(AudioPassthroughPreferences.ensureLoaded());
  }

  Future<void> _loadPreferences() async {
    final server = widget.serverName;
    final directPlay = await PlaybackPreferences.getDirectPlay(
      serverName: server,
    );
    final transcode = await PlaybackPreferences.getTranscode(
      serverName: server,
    );
    final maxVideoHeight = await PlaybackPreferences.getMaxVideoHeight(
      serverName: server,
    );
    final autoSkipIntro = await PlaybackPreferences.getAutoSkipIntro(
      serverName: server,
    );
    if (!mounted) return;
    setState(() {
      _directPlay = directPlay;
      _transcode = transcode;
      _maxVideoHeight = maxVideoHeight;
      _autoSkipIntro = autoSkipIntro;
    });
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final server = widget.serverName;

    return Scaffold(
      appBar: AppBar(title: Text(loc.playbackSettings)),
      body: FutureBuilder<void>(
        future: _preferencesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          return ListView(
            padding: const EdgeInsets.all(16.0),
            children: [
              SettingsIntro(loc.playbackIntro),
              SettingsSection(
                key: const ValueKey('playback-section-streaming'),
                title: loc.playbackSectionStreaming,
                hint: loc.playbackHintStreaming,
                children: [
                  SwitchListTile(
                    key: const ValueKey('playback-direct-play'),
                    secondary: const Icon(Icons.play_circle_outline),
                    title: Text(loc.directPlay),
                    subtitle: Text(loc.directPlayDescription),
                    // Web cannot direct play, so it streams the transcoded variants no matter
                    // what is stored: show that instead of a switch that changes nothing.
                    value: kIsWeb ? false : _directPlay,
                    onChanged: kIsWeb
                        ? null
                        : (value) {
                            PlaybackPreferences.setDirectPlay(
                              value,
                              serverName: server,
                            );
                            setState(() => _directPlay = value);
                          },
                  ),
                  SwitchListTile(
                    key: const ValueKey('playback-transcode'),
                    secondary: const Icon(Icons.transform),
                    title: Text(loc.transcode),
                    subtitle: Text(loc.transcodeDescription),
                    value: kIsWeb ? true : _transcode,
                    onChanged: kIsWeb
                        ? null
                        : (value) {
                            PlaybackPreferences.setTranscode(
                              value,
                              serverName: server,
                            );
                            setState(() => _transcode = value);
                          },
                  ),
                  ListTile(
                    key: const ValueKey('playback-max-quality'),
                    leading: const Icon(Icons.high_quality_outlined),
                    title: Text(loc.maxQuality),
                    subtitle: Text(loc.maxQualityDescription),
                    trailing: DropdownButton<int?>(
                      value: _maxVideoHeight,
                      onChanged: (value) {
                        PlaybackPreferences.setMaxVideoHeight(
                          value,
                          serverName: server,
                        );
                        setState(() => _maxVideoHeight = value);
                      },
                      items: [
                        DropdownMenuItem(
                          value: null,
                          child: Text(loc.qualityAuto),
                        ),
                        const DropdownMenuItem(value: 720, child: Text('720p')),
                        const DropdownMenuItem(value: 480, child: Text('480p')),
                      ],
                    ),
                  ),
                ],
              ),
              SettingsSection(
                key: const ValueKey('playback-section-during'),
                title: loc.playbackSectionDuringPlayback,
                hint: loc.playbackHintDuringPlayback,
                children: [
                  SwitchListTile(
                    key: const ValueKey('playback-auto-skip-intro'),
                    secondary: const Icon(Icons.skip_next_outlined),
                    title: Text(loc.autoSkipIntro),
                    subtitle: Text(loc.autoSkipIntroDescription),
                    value: _autoSkipIntro,
                    onChanged: (value) {
                      PlaybackPreferences.setAutoSkipIntro(
                        value,
                        serverName: server,
                      );
                      setState(() => _autoSkipIntro = value);
                    },
                  ),
                ],
              ),
              // Not one of the server's settings: it is about the receiver
              // this computer is wired to.
              if (audioPassthroughSupported)
                SettingsSection(
                  key: const ValueKey('playback-section-sound'),
                  title: loc.playbackSectionSound,
                  hint: loc.playbackHintSound,
                  children: [
                    ValueListenableBuilder<bool>(
                      valueListenable: AudioPassthroughPreferences.enabled,
                      builder: (context, enabled, _) => SwitchListTile(
                        key: const ValueKey('playback-audio-passthrough'),
                        secondary: const Icon(Icons.surround_sound_outlined),
                        title: Text(loc.audioPassthrough),
                        subtitle: Text(loc.audioPassthroughDescription),
                        value: enabled,
                        onChanged: (value) => unawaited(
                            AudioPassthroughPreferences.setEnabled(value)),
                      ),
                    ),
                  ],
                ),
            ],
          );
        },
      ),
    );
  }
}
