import 'package:material_ui/material_ui.dart';

import '../format.dart';
import '../onboarding/onboarding_view_model.dart';
import 'profile_view_model.dart';

const profileLanguageKey = ValueKey('profile-language');
const profileLevelKey = ValueKey('profile-level');
const profileEntriesKey = ValueKey('profile-entries');

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key, required this.viewModel});
  final ProfileViewModel viewModel;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void dispose() {
    widget.viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = widget.viewModel;
    return Scaffold(
      appBar: AppBar(title: const Text('Your profile')),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: vm,
          builder: (context, _) => vm.profile == null
              ? const Center(child: CircularProgressIndicator())
              : ListView(
                  padding: const EdgeInsets.all(20),
                  children: vm.editing ? _form(context) : _details(context),
                ),
        ),
      ),
    );
  }

  /// Steps 2–3: the saved profile and what feedback requests include.
  List<Widget> _details(BuildContext context) {
    final vm = widget.viewModel;
    final profile = vm.profile!;
    final theme = Theme.of(context);
    return [
      _fact(profileLanguageKey, 'Language', profile.targetLanguage),
      _fact(profileLevelKey, 'Level', vm.levelLabel),
      _fact(profileEntriesKey, 'Entries', '${vm.entryCount}'),
      _fact(null, 'Set up', formatDate(profile.setupCompletedAt)),
      const SizedBox(height: 8),
      FilledButton(onPressed: vm.deleting ? null : vm.edit, child: const Text('Edit profile')),
      const SizedBox(height: 32),
      Text('Shared with feedback requests', style: theme.textTheme.titleMedium),
      const SizedBox(height: 4),
      const Text('Recordings never leave this phone. A feedback request sends the transcript '
          'and your most frequent patterns:'),
      const SizedBox(height: 8),
      if (vm.patterns.isEmpty)
        const Text('No patterns yet. They appear after your first feedback.')
      else
        for (final p in vm.patterns)
          ListTile(
            contentPadding: EdgeInsets.zero,
            dense: true,
            title: Text(p.pattern),
            subtitle: Text(p.category),
            trailing: Text('${p.occurrences}×'),
          ),
      const SizedBox(height: 32),
      if (vm.deleteFailed) ...[
        Text('Data not deleted. Nothing was removed.', style: TextStyle(color: theme.colorScheme.error)),
        TextButton(onPressed: vm.deleting ? null : _delete, child: const Text('Try again')),
      ],
      TextButton(
        onPressed: vm.deleting ? null : _confirmDelete,
        style: TextButton.styleFrom(foregroundColor: theme.colorScheme.error),
        child: const Text('Delete all my data'),
      ),
    ];
  }

  /// Steps 5–6 and A1–A2.
  List<Widget> _form(BuildContext context) {
    final vm = widget.viewModel;
    final saved = vm.profile!.targetLanguage;
    final theme = Theme.of(context);
    return [
      Text('Language', style: theme.textTheme.titleMedium),
      _choices(OnboardingViewModel.languages, vm.language, vm.selectLanguage),
      if (vm.language != saved)
        Text('Entries you already recorded stay in $saved. New entries use ${vm.language}.',
            style: theme.textTheme.bodySmall),
      const SizedBox(height: 24),
      Text('Level', style: theme.textTheme.titleMedium),
      _choices(OnboardingViewModel.levels, vm.level, vm.selectLevel),
      const SizedBox(height: 32),
      if (vm.saveFailed)
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Text('Changes not saved. Your choices are kept.', style: TextStyle(color: theme.colorScheme.error)),
        ),
      FilledButton(onPressed: vm.saving ? null : vm.save, child: Text(vm.saveFailed ? 'Try again' : 'Save changes')),
      TextButton(onPressed: vm.saving ? null : vm.cancelEdit, child: const Text('Cancel')),
    ];
  }

  Widget _fact(Key? key, String label, String value) =>
      ListTile(key: key, contentPadding: EdgeInsets.zero, title: Text(label), trailing: Text(value));

  Widget _choices(List<String> options, String? selected, ValueChanged<String> onSelected) => Wrap(
        spacing: 8,
        children: [
          for (final o in options)
            ChoiceChip(label: Text(o), selected: o == selected, onSelected: (_) => onSelected(o)),
        ],
      );

  Future<void> _confirmDelete() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete all your data?'),
        content: const Text('This removes your profile, recordings, transcripts and feedback from this phone. '
            'It cannot be undone.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
          TextButton(onPressed: () => Navigator.pop(context, true), child: const Text('Delete everything')),
        ],
      ),
    );
    if (confirmed ?? false) await _delete();
  }

  /// Back to the journal, which then opens setup because no profile exists.
  Future<void> _delete() async {
    final deleted = await widget.viewModel.deleteAllData();
    if (!deleted || !mounted) return;
    Navigator.pop(context);
  }
}
