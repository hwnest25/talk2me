import 'package:material_ui/material_ui.dart';

import 'data/database.dart';
import 'data/repositories/feedback_repository.dart';
import 'data/repositories/journal_repository.dart';
import 'data/repositories/profile_repository.dart';
import 'data/services/audio_recorder_service.dart';
import 'data/services/transcription_service.dart';
import 'ui/feedback/feedback_screen.dart';
import 'ui/feedback/feedback_view_model.dart';
import 'ui/journal/journal_screen.dart';
import 'ui/journal/recording_view_model.dart';
import 'ui/onboarding/onboarding_screen.dart';
import 'ui/onboarding/onboarding_view_model.dart';

/// Opens the journal when a profile exists (UC-O01 A6), otherwise onboarding.
class Talk2MeApp extends StatefulWidget {
  const Talk2MeApp({
    super.key,
    required this.profiles,
    required this.journal,
    required this.feedback,
    required this.recorder,
    required this.transcriber,
  });

  final ProfileRepository profiles;
  final JournalRepository journal;
  final FeedbackRepository feedback;
  final AudioRecorderService recorder;
  final TranscriptionService transcriber;

  @override
  State<Talk2MeApp> createState() => _Talk2MeAppState();
}

class _Talk2MeAppState extends State<Talk2MeApp> {
  bool _loading = true;
  LearnerProfile? _profile;
  late final _onboarding = OnboardingViewModel(widget.profiles);
  RecordingViewModel? _recording;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    final profile = await widget.profiles.getProfile();
    if (!mounted) return;
    setState(() {
      _profile = profile;
      _loading = false;
      if (profile != null) {
        _recording ??= RecordingViewModel(profile, widget.journal, widget.recorder, widget.transcriber);
      }
    });
  }

  @override
  void dispose() {
    _onboarding.dispose();
    _recording?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Talk2Me',
      theme: ThemeData(colorSchemeSeed: const Color(0xFF7C3AED)),
      home: Builder(
        builder: (context) => _loading
            ? const Scaffold(body: Center(child: CircularProgressIndicator()))
            : _profile == null
                ? OnboardingScreen(viewModel: _onboarding, onDone: _loadProfile)
                : JournalScreen(viewModel: _recording!, onFeedback: () => _openFeedback(context)),
      ),
    );
  }

  void _openFeedback(BuildContext context) {
    final vm = FeedbackViewModel(_recording!.entry!, _profile!, widget.feedback, widget.profiles);
    Navigator.push(context, MaterialPageRoute(builder: (_) => FeedbackScreen(viewModel: vm)));
  }
}
