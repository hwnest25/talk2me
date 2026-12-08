import 'package:material_ui/material_ui.dart';

import 'recording_view_model.dart';

class JournalScreen extends StatelessWidget {
  const JournalScreen({
    super.key,
    required this.viewModel,
    required this.onFeedback,
    required this.onHistory,
    required this.onProfile,
  });
  final RecordingViewModel viewModel;
  final VoidCallback onFeedback;
  final VoidCallback onHistory;
  final VoidCallback onProfile;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Talk2Me'), actions: [
        // Unavailable while an entry is recorded, saved or transcribed, so its data cannot change underneath.
        ListenableBuilder(
          listenable: viewModel,
          builder: (context, _) {
            final idle = viewModel.state == RecordingState.idle;
            return Row(mainAxisSize: MainAxisSize.min, children: [
              IconButton(tooltip: 'History', onPressed: idle ? onHistory : null, icon: const Icon(Icons.history)),
              IconButton(
                  tooltip: 'Profile', onPressed: idle ? onProfile : null, icon: const Icon(Icons.person_outline)),
            ]);
          },
        ),
      ]),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: viewModel,
          builder: (context, _) {
            final vm = viewModel;
            final entry = vm.entry;
            return ListView(padding: const EdgeInsets.all(20), children: [
              if (vm.state == RecordingState.recording) ..._recording(context),
              if (vm.state == RecordingState.processing)
                const ListTile(leading: CircularProgressIndicator(), title: Text('Saving and transcribing…')),
              if (vm.state == RecordingState.idle)
                FilledButton.icon(
                    onPressed: vm.startRecording, icon: const Icon(Icons.mic), label: const Text('Record')),
              if (vm.message != null) ...[
                const SizedBox(height: 16),
                Text(vm.message!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
                if (vm.retry != null) TextButton(onPressed: vm.retry, child: const Text('Try again')),
              ],
              const SizedBox(height: 24),
              if (entry == null)
                const Text('No entries yet. Tap Record and speak for at least 30 seconds.')
              else
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('Latest entry · ${entry.durationSeconds} s · ${entry.targetLanguage}',
                          style: Theme.of(context).textTheme.labelLarge),
                      const SizedBox(height: 8),
                      Text(entry.transcript ?? 'Needs transcription'),
                      if (entry.transcript == null && vm.state == RecordingState.idle && vm.retry == null)
                        TextButton(onPressed: vm.transcribeAgain, child: const Text('Transcribe again')),
                      Row(children: [
                        TextButton.icon(onPressed: vm.play, icon: const Icon(Icons.play_arrow), label: const Text('Play')),
                        const Spacer(),
                        FilledButton.tonal(
                          onPressed: (entry.transcript ?? '').isEmpty || vm.state != RecordingState.idle
                              ? null
                              : onFeedback,
                          child: const Text('Get feedback'),
                        ),
                      ]),
                    ]),
                  ),
                ),
            ]);
          },
        ),
      ),
    );
  }

  List<Widget> _recording(BuildContext context) {
    final vm = viewModel;
    final left = RecordingViewModel.minSeconds - vm.elapsed;
    return [
      Text('Recording ${vm.elapsed ~/ 60}:${(vm.elapsed % 60).toString().padLeft(2, '0')}',
          style: Theme.of(context).textTheme.headlineMedium),
      const SizedBox(height: 16),
      FilledButton(
        onPressed: vm.canStop ? vm.stopAndSave : null,
        child: Text(vm.canStop ? 'Stop and save' : 'Stop and save (in $left s)'),
      ),
      TextButton(onPressed: () => _confirmCancel(context), child: const Text('Cancel recording')),
    ];
  }

  Future<void> _confirmCancel(BuildContext context) async {
    final discard = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Discard this recording?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Keep recording')),
          TextButton(onPressed: () => Navigator.pop(context, true), child: const Text('Discard')),
        ],
      ),
    );
    if (discard ?? false) await viewModel.cancelRecording();
  }
}
