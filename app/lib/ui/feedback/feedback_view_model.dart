import 'package:flutter/foundation.dart';

import '../../data/database.dart';
import '../../data/repositories/feedback_repository.dart';
import '../../data/repositories/profile_repository.dart';
import '../../data/services/feedback_api_client.dart';

enum FeedbackState { loading, pending, ready, offline, failed, unsaved }

/// UC-F01: show saved feedback, or request, save and show new feedback.
class FeedbackViewModel extends ChangeNotifier {
  FeedbackViewModel(this.entry, this.profile, this._feedback, this._profiles) {
    _load();
  }

  final JournalEntry entry;
  final LearnerProfile profile;
  final FeedbackRepository _feedback;
  final ProfileRepository _profiles;

  FeedbackState state = FeedbackState.loading;
  List<Tip> tips = [];
  bool _disposed = false;

  Future<void> _load() async {
    final saved = await _feedback.getSaved(entry.id);
    if (saved == null) return requestFeedback();
    tips = saved; // A1: no new request, no second profile update
    _set(FeedbackState.ready);
  }

  /// Also "Try again" after A3 and A4. Keeps running if the learner leaves (A7).
  Future<void> requestFeedback() async {
    if (state == FeedbackState.pending) return; // one request per entry at a time
    _set(FeedbackState.pending);
    try {
      tips = await _feedback.request(entry, profile, await _profiles.compactSummary(profile));
    } on FeedbackOffline {
      return _set(FeedbackState.offline);
    } catch (_) {
      return _set(FeedbackState.failed);
    }
    await saveFeedback();
  }

  /// Also "Save again" after A6, without a new AI request.
  Future<void> saveFeedback() async {
    try {
      await _feedback.save(entry, tips);
      _set(FeedbackState.ready);
    } catch (_) {
      _set(FeedbackState.unsaved);
    }
  }

  void _set(FeedbackState next) {
    state = next;
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
