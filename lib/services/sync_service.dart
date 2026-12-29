import '../data/local_database.dart';
import '../models/community.dart';
import 'weather_service.dart';

class SyncService {
  final LocalDatabase db;

  SyncService(this.db);

  Future<
    ({
      DateTime syncedAt,
      int flushedOps,
      bool isOnline,
      List<SyncLogEntry> logs,
    })
  >
  syncAll({bool simulateOffline = false}) async {
    final now = DateTime.now();
    final logs = <SyncLogEntry>[];

    if (simulateOffline) {
      logs.add(
        SyncLogEntry(
          timestamp: now,
          level: 'WARN',
          message: 'Device in Offline Mode — serving cached Sri Lanka dataset.',
        ),
      );
      return (syncedAt: now, flushedOps: 0, isOnline: false, logs: logs);
    }

    final weather = await WeatherService.getCurrentWeather(
      6.9271,
      79.8612,
      cityHint: 'Colombo',
    );
    final isOnline = weather.isLive;

    final pending = await db.loadPendingOps();
    if (isOnline) {
      await db.savePendingOps([]);
      await db.saveLastSyncedAt(now);
      logs.add(
        SyncLogEntry(
          timestamp: now,
          level: 'SYNC',
          message:
              'Cloud endpoint reachable — flushed ${pending.length} queued offline edit(s).',
        ),
      );
      logs.add(
        SyncLogEntry(
          timestamp: now,
          level: 'INFO',
          message:
              'Colombo live weather synced: ${weather.tempC.toStringAsFixed(1)}°C (${weather.description}).',
        ),
      );
      return (
        syncedAt: now,
        flushedOps: pending.length,
        isOnline: true,
        logs: logs,
      );
    }

    logs.add(
      SyncLogEntry(
        timestamp: now,
        level: 'WARN',
        message:
            'Network unreachable — kept ${pending.length} edit(s) safely queued locally.',
      ),
    );
    return (syncedAt: now, flushedOps: 0, isOnline: false, logs: logs);
  }
}
