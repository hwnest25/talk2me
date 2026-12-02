import 'package:material_ui/material_ui.dart';

import '../../data/services/feedback_api_client.dart';
import 'feedback_view_model.dart';

class FeedbackScreen extends StatefulWidget {
  const FeedbackScreen({super.key, required this.viewModel});
  final FeedbackViewModel viewModel;

  @override
  State<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  @override
  void dispose() {
    widget.viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = widget.viewModel;
    return Scaffold(
      appBar: AppBar(title: const Text('Feedback')),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: vm,
          builder: (context, _) => ListView(padding: const EdgeInsets.all(20), children: [
            Text('What you said', style: Theme.of(context).textTheme.labelLarge),
            Text(vm.entry.transcript ?? ''),
            const SizedBox(height: 24),
            ...switch (vm.state) {
              FeedbackState.loading || FeedbackState.pending => [
                  const ListTile(leading: CircularProgressIndicator(), title: Text('Getting feedback…')),
                ],
              FeedbackState.offline => _problem(context,
                  'New feedback needs an internet connection. Your entry is saved on this phone.'),
              FeedbackState.failed => _problem(context, 'Feedback could not be loaded. Nothing was saved.'),
              FeedbackState.unsaved => [
                  Text('Feedback not saved on this phone yet.',
                      style: TextStyle(color: Theme.of(context).colorScheme.error)),
                  TextButton(onPressed: vm.saveFeedback, child: const Text('Save again')),
                  ..._tips(context),
                ],
              FeedbackState.ready => _tips(context),
            },
          ]),
        ),
      ),
    );
  }

  List<Widget> _problem(BuildContext context, String text) => [
        Text(text, style: TextStyle(color: Theme.of(context).colorScheme.error)),
        const SizedBox(height: 12),
        FilledButton(onPressed: widget.viewModel.requestFeedback, child: const Text('Try again')),
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Back to journal')),
      ];

  List<Widget> _tips(BuildContext context) => [
        for (final (category, title) in [('grammar', 'Grammar'), ('vocabulary', 'Vocabulary')]) ...[
          Text(title, style: Theme.of(context).textTheme.titleMedium),
          ..._section(context, widget.viewModel.tips.where((t) => t.category == category).toList(), title),
          const SizedBox(height: 16),
        ],
        Text('Suggestions come from AI and can be wrong.', style: Theme.of(context).textTheme.bodySmall),
      ];

  List<Widget> _section(BuildContext context, List<Tip> tips, String title) => tips.isEmpty
      ? [Text('No ${title.toLowerCase()} suggestions were returned.')]
      : [
          for (final t in tips)
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text('${t.original} → ${t.suggested}'),
              subtitle: Text(t.explanation),
            ),
        ];
}
