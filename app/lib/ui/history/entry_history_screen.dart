import 'package:material_ui/material_ui.dart';

import '../../data/database.dart';
import '../../data/repositories/journal_repository.dart';
import '../format.dart';
import 'entry_history_view_model.dart';

/// Identifies one entry's row in the list.
ValueKey<String> historyEntryKey(int entryId) => ValueKey('history-entry-$entryId');

class EntryHistoryScreen extends StatefulWidget {
  const EntryHistoryScreen({super.key, required this.viewModel, required this.onFeedback});
  final EntryHistoryViewModel viewModel;

  /// Opens UC-F01 for one entry and completes when the learner comes back.
  final Future<void> Function(JournalEntry entry) onFeedback;

  @override
  State<EntryHistoryScreen> createState() => _EntryHistoryScreenState();
}

class _EntryHistoryScreenState extends State<EntryHistoryScreen> {
  @override
  void dispose() {
    widget.viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = widget.viewModel;
    return Scaffold(
      appBar: AppBar(title: const Text('History')),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: vm,
          builder: (context, _) {
            if (vm.loading) return const Center(child: CircularProgressIndicator());
            if (vm.items.isEmpty) {
              return const Padding(
                padding: EdgeInsets.all(20),
                child: Text('No entries yet. Record one from the journal.'),
              );
            }
            return ListView(
              padding: const EdgeInsets.all(12),
              children: [for (final item in vm.items) _row(context, item)],
            );
          },
        ),
      ),
    );
  }

  Widget _row(BuildContext context, HistoryItem item) {
    final e = item.entry;
    final theme = Theme.of(context);
    final transcript = e.transcript ?? '';
    return Card(
      key: historyEntryKey(e.id),
      child: ListTile(
        title: Text('${formatDateTime(e.createdAt)} · ${e.durationSeconds} s · ${e.targetLanguage}',
            style: theme.textTheme.labelLarge),
        subtitle: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          if (transcript.isNotEmpty) Text(transcript, maxLines: 2, overflow: TextOverflow.ellipsis),
          const SizedBox(height: 4),
          Text(
            item.hasFeedback
                ? 'Feedback saved'
                : transcript.isEmpty
                    ? 'Needs transcription'
                    : 'No feedback yet',
            style: theme.textTheme.labelSmall,
          ),
        ]),
        onTap: () => _open(item),
      ),
    );
  }

  Future<void> _open(HistoryItem item) async {
    widget.viewModel.select(item);
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => EntryDetailScreen(viewModel: widget.viewModel, onFeedback: widget.onFeedback)),
    );
  }
}

/// One entry: transcript, playback, feedback and deletion (UC-P01 steps 4–5, A2–A4).
class EntryDetailScreen extends StatelessWidget {
  const EntryDetailScreen({super.key, required this.viewModel, required this.onFeedback});
  final EntryHistoryViewModel viewModel;
  final Future<void> Function(JournalEntry entry) onFeedback;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Entry')),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: viewModel,
          builder: (context, _) {
            final item = viewModel.selected;
            if (item == null) return const SizedBox.shrink(); // deleted; this screen is closing
            final e = item.entry;
            final theme = Theme.of(context);
            final hasTranscript = (e.transcript ?? '').isNotEmpty;
            return ListView(padding: const EdgeInsets.all(20), children: [
              Text('${formatDateTime(e.createdAt)} · ${e.durationSeconds} s · ${e.targetLanguage}',
                  style: theme.textTheme.labelLarge),
              const SizedBox(height: 8),
              Text(hasTranscript ? e.transcript! : 'Needs transcription'),
              Row(children: [
                TextButton.icon(onPressed: viewModel.play, icon: const Icon(Icons.play_arrow), label: const Text('Play')),
                const Spacer(),
                FilledButton.tonal(
                  onPressed: hasTranscript && !viewModel.deleting ? () => _feedback(e) : null,
                  child: Text(item.hasFeedback ? 'View feedback' : 'Get feedback'),
                ),
              ]),
              const SizedBox(height: 32),
              if (viewModel.deleteFailed) ...[
                Text('Entry not deleted. Nothing was removed.', style: TextStyle(color: theme.colorScheme.error)),
                TextButton(onPressed: viewModel.deleting ? null : () => _delete(context), child: const Text('Try again')),
              ],
              TextButton(
                onPressed: viewModel.deleting ? null : () => _confirmDelete(context),
                style: TextButton.styleFrom(foregroundColor: theme.colorScheme.error),
                child: const Text('Delete entry'),
              ),
            ]);
          },
        ),
      ),
    );
  }

  Future<void> _feedback(JournalEntry entry) async {
    await onFeedback(entry);
    await viewModel.load(); // the entry may now have saved feedback
  }

  Future<void> _confirmDelete(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete this entry?'),
        content: const Text('This removes the recording, its transcript and its feedback from this phone. '
            'It cannot be undone.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Keep entry')),
          TextButton(onPressed: () => Navigator.pop(context, true), child: const Text('Delete')),
        ],
      ),
    );
    if (!(confirmed ?? false) || !context.mounted) return;
    await _delete(context);
  }

  Future<void> _delete(BuildContext context) async {
    final deleted = await viewModel.deleteSelected();
    if (!deleted || !context.mounted) return;
    Navigator.pop(context);
  }
}
