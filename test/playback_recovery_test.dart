import 'package:duanju_app/models.dart';
import 'package:duanju_app/playback_recovery.dart';
import 'package:flutter_test/flutter_test.dart';

PlaybackPlan _plan({int routeIndex = 0, int routeCount = 10}) => PlaybackPlan(
  url: 'https://media.test/ep.m3u8',
  session: 'session',
  routeIndex: routeIndex,
  routeCount: routeCount,
);

void main() {
  test('uses alternatives then refreshes before stopping', () {
    final recovery = PlaybackRecovery();
    expect(
      recovery.next(_plan()),
      PlaybackRecoveryAction.alternative,
    );
    expect(
      recovery.next(_plan(routeIndex: 1)),
      PlaybackRecoveryAction.alternative,
    );
    expect(
      recovery.next(_plan(routeIndex: 2)),
      PlaybackRecoveryAction.alternative,
    );
    expect(
      recovery.next(_plan(routeIndex: 3)),
      PlaybackRecoveryAction.refresh,
    );
    expect(
      recovery.next(_plan(routeIndex: 0)),
      PlaybackRecoveryAction.alternative,
    );
    expect(
      recovery.next(_plan(routeIndex: 1)),
      PlaybackRecoveryAction.stop,
    );
  });

  test('single route plan refreshes before stopping', () {
    final recovery = PlaybackRecovery();
    expect(
      recovery.next(_plan(routeIndex: 0, routeCount: 1)),
      PlaybackRecoveryAction.refresh,
    );
    expect(
      recovery.next(_plan(routeIndex: 0, routeCount: 1)),
      PlaybackRecoveryAction.stop,
    );
  });

  test('reset gives a fresh attempt sequence', () {
    final recovery = PlaybackRecovery();
    for (var i = 0; i < 5; i++) {
      recovery.next(_plan(routeIndex: i.clamp(0, 2)));
    }
    expect(recovery.next(_plan()), PlaybackRecoveryAction.stop);
    recovery.reset();
    expect(recovery.next(_plan()), PlaybackRecoveryAction.alternative);
  });

  test('stalled triggers after timeout without position progress', () {
    final health = PlaybackHealth();
    final start = DateTime(2026);
    expect(
      health.stalled(
        position: Duration.zero,
        playing: true,
        foreground: true,
        now: start,
      ),
      isFalse,
    );
    expect(
      health.stalled(
        position: Duration.zero,
        playing: true,
        foreground: true,
        now: start.add(const Duration(seconds: 19)),
      ),
      isFalse,
    );
    expect(
      health.stalled(
        position: Duration.zero,
        playing: true,
        foreground: true,
        now: start.add(const Duration(seconds: 20)),
      ),
      isTrue,
    );
    expect(
      health.stalled(
        position: const Duration(seconds: 1),
        playing: true,
        foreground: true,
        now: start.add(const Duration(seconds: 21)),
      ),
      isFalse,
    );
  });
}
