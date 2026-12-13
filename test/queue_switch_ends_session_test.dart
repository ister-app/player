import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:media_kit/media_kit.dart';
import 'package:player/graphql/fragmentMediafiles.graphql.dart';
import 'package:player/graphql/fragmentPlayQueue.graphql.dart';
import 'package:player/graphql/schema.graphql.dart';
import 'package:player/utils/ClientManager.dart';
import 'package:player/utils/MediaPlayerHandler.dart';
import 'package:player/utils/SleepTimerService.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

/// Starting another queue has to end the session of the one it replaces.
/// Nothing else does — the heartbeat just moves on, and the server only
/// expires a session a minute after its last update, so "now playing" showed
/// one device playing two things for that minute.
const _server = 'test-server';

Fragment$fragmentMediaFiles _mediaFile(String id) => Fragment$fragmentMediaFiles(
      id: id,
      path: '/music/$id.flac',
      size: 1,
      durationInMilliseconds: 180000,
      directory: Fragment$fragmentMediaFiles$directory(
        servingNode: Fragment$fragmentMediaFiles$directory$servingNode(
            url: 'http://node.example'),
      ),
    );

Fragment$fragmentPlayQueue$playQueueItems _trackItem(String id, double position) =>
    Fragment$fragmentPlayQueue$playQueueItems(
      accessible: true,
      id: id,
      position: position,
      track: Fragment$fragmentPlayQueue$playQueueItems$track(
        id: 'track-$id',
        number: 1,
        discNumber: 1,
        artist: Fragment$fragmentPlayQueue$playQueueItems$track$artist(
            id: 'artist-1', name: 'The Artist'),
        artists: const [],
        album: Fragment$fragmentPlayQueue$playQueueItems$track$album(
            id: 'album-1', name: 'The Album'),
        mediaFile: [_mediaFile('mf-$id')],
      ),
    );

Fragment$fragmentPlayQueue _queue(String id) => Fragment$fragmentPlayQueue(
      id: id,
      currentItemId: 'item-1',
      progressInMilliseconds: 0,
      shuffle: false,
      sourceType: Enum$PlayQueueSourceType.ARTIST,
      sourceExhausted: true,
      controlAllowedUserIds: const [],
      playQueueItems: [_trackItem('item-1', 1)],
    );

/// Records every `sendPlaybackCommand` as "COMMAND queue-id".
MockClient _fakeGraphQL(List<String> commands) => MockClient((request) async {
      final body = json.decode(request.body) as Map<String, dynamic>;
      final query = body['query'] as String? ?? '';
      final variables = body['variables'] as Map<String, dynamic>? ?? const {};
      Map<String, dynamic> payload;
      if (query.contains('sendPlaybackCommand')) {
        commands.add('${variables['command']} ${variables['playQueueId']}');
        payload = {
          'data': {'__typename': 'Mutation', 'sendPlaybackCommand': true}
        };
      } else if (query.contains('updatePlayQueue')) {
        payload = {
          'data': {
            '__typename': 'Mutation',
            'updatePlayQueue':
                _queue('${variables['id'] ?? variables['playQueueId'] ?? 'pq-1'}')
                    .toJson()
          }
        };
      } else if (query.contains('subscription')) {
        payload = {
          'errors': [
            {'message': 'no subscriptions in test'}
          ]
        };
      } else {
        payload = {
          'data': {'__typename': 'Query'}
        };
      }
      return http.Response(json.encode(payload), 200,
          headers: {'content-type': 'application/json'});
    });

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(
          const MethodChannel('com.alexmercerind/media_kit_video'),
          (call) async => null);
  MediaKit.ensureInitialized();
  final handler = MediaPlayerHandler.instance;
  late List<String> commands;
  late GraphQLClient client;

  Future<void> settle() =>
      Future<void>.delayed(const Duration(milliseconds: 100));

  setUp(() async {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    ClientManager.clients.clear();
    SleepTimerService.instance.showMessage = (_) {};
    commands = [];
    ClientManager.testClientBuilder = (_) => GraphQLClient(
          link: HttpLink('https://api.example/graphql',
              httpClient: _fakeGraphQL(commands)),
          cache: GraphQLCache(),
        );
    client = ClientManager.getClientForUrl(_server).value;
    // Leaves no queue and no intent to play behind, whatever ran before.
    await handler.endPlaybackLocally(flushProgress: false);
    await settle();
    commands.clear();
  });

  tearDown(() async {
    SleepTimerService.instance.notifyPlaybackStopped();
    await handler.endPlaybackLocally(flushProgress: false);
    await settle();
    ClientManager.testClientBuilder = null;
  });

  test('a new queue stops the session of the one it replaces', () async {
    await handler.startFromServerQueue(client, _queue('pq-1'), _server);
    await settle();
    expect(commands, isEmpty);

    await handler.startFromServerQueue(client, _queue('pq-2'), _server);
    await settle();
    expect(commands, ['STOP pq-1']);
    expect(handler.playQueue?.id, 'pq-2');
  });

  test('restarting the same queue stops nothing', () async {
    await handler.startFromServerQueue(client, _queue('pq-1'), _server);
    await handler.startFromServerQueue(client, _queue('pq-1'), _server);
    await settle();
    expect(commands, isEmpty);
  });

  test('a queue that was only restored is not this device\'s to stop',
      () async {
    // What the start-up restore does: adopt the last queue, paused. It may
    // be playing on the user's phone right now.
    handler.graphQLClient = client;
    handler.serverName = _server;
    handler.playQueue = _queue('pq-restored');

    await handler.startFromServerQueue(client, _queue('pq-2'), _server);
    await settle();
    expect(commands, isEmpty);
  });

  test('once resumed here, a restored queue is ended like any other',
      () async {
    handler.graphQLClient = client;
    handler.serverName = _server;
    handler.playQueue = _queue('pq-restored');
    await handler.play();

    await handler.startFromServerQueue(client, _queue('pq-2'), _server);
    await settle();
    expect(commands, ['STOP pq-restored']);
  });
}
