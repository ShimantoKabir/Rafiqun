import 'package:flutter/foundation.dart';

import '../models/prayer_models.dart';
import '../services/contracts.dart';

/// MVVM ViewModel for completed prayer history logs and today's 5-Fard completion badges.
class HistoryViewModel extends ChangeNotifier {
  HistoryViewModel({
    required this._historyRepository,
  });

  final IPrayerHistoryRepository _historyRepository;
  List<CompletedPrayerRecord> _history = const [];

  List<CompletedPrayerRecord> get history => _history;

  Set<PrayerPresetId> get completedTodayFardIds {
    final now = DateTime.now();
    final done = <PrayerPresetId>{};
    for (final item in _history) {
      final dt = item.completedAt;
      if (dt.year == now.year && dt.month == now.month && dt.day == now.day) {
        done.add(item.prayerId);
      }
    }
    return done;
  }

  Future<void> initialize() async {
    _history = await _historyRepository.loadHistory();
    notifyListeners();
  }

  Future<void> recordCompletedPrayer(PrayerSpec prayer) async {
    _history = await _historyRepository.addCompletedPrayer(prayer);
    notifyListeners();
  }

  Future<void> deleteHistoryRecord(String recordId) async {
    _history = await _historyRepository.deleteCompletedPrayer(recordId);
    notifyListeners();
  }

  Future<void> clearHistory() async {
    await _historyRepository.clearHistory();
    _history = const [];
    notifyListeners();
  }
}
