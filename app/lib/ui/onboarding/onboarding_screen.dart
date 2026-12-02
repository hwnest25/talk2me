import 'package:material_ui/material_ui.dart';

import 'onboarding_view_model.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key, required this.viewModel, required this.onDone});
  final OnboardingViewModel viewModel;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Welcome to Talk2Me')),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: viewModel,
          builder: (context, _) => Padding(
            padding: const EdgeInsets.all(20),
            child: viewModel.onNotice ? _notice(context) : _form(context),
          ),
        ),
      ),
    );
  }

  Widget _form(BuildContext context) {
    final vm = viewModel;
    return ListView(children: [
      Text('Which language do you want to practise?', style: Theme.of(context).textTheme.titleMedium),
      _choices(OnboardingViewModel.languages, vm.language, vm.selectLanguage),
      if (vm.showErrors && vm.language == null) _error(context, 'Choose a target language.'),
      const SizedBox(height: 24),
      Text('How well do you speak it?', style: Theme.of(context).textTheme.titleMedium),
      _choices(OnboardingViewModel.levels, vm.level, vm.selectLevel),
      if (vm.showErrors && vm.level == null) _error(context, 'Choose a level.'),
      const SizedBox(height: 32),
      FilledButton(onPressed: vm.next, child: const Text('Continue')),
    ]);
  }

  Widget _notice(BuildContext context) {
    final vm = viewModel;
    return ListView(children: [
      Text('How Talk2Me uses your data', style: Theme.of(context).textTheme.titleLarge),
      const SizedBox(height: 12),
      const Text('Your recordings stay on this phone. Transcription happens on the device.\n\n'
          'When you ask for feedback, only the written transcript and a short summary of your '
          'learning profile are sent to our server, which passes them to Anthropic\'s Claude. '
          'The server does not keep them.\n\n'
          'Please do not include sensitive personal information in your entries.'),
      const SizedBox(height: 24),
      if (vm.saveFailed) ...[
        _error(context, 'Profile not saved. Your choices are kept.'),
        FilledButton(onPressed: vm.saving ? null : _finish, child: const Text('Try again')),
      ] else
        FilledButton(onPressed: vm.saving ? null : _finish, child: const Text('Finish setup')),
      TextButton(onPressed: vm.saving ? null : vm.back, child: const Text('Back')),
    ]);
  }

  Future<void> _finish() async {
    if (await viewModel.finishSetup()) onDone();
  }

  Widget _choices(List<String> options, String? selected, ValueChanged<String> onSelected) => Wrap(
        spacing: 8,
        children: [
          for (final o in options)
            ChoiceChip(label: Text(o), selected: o == selected, onSelected: (_) => onSelected(o)),
        ],
      );

  Widget _error(BuildContext context, String text) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Text(text, style: TextStyle(color: Theme.of(context).colorScheme.error)),
      );
}
