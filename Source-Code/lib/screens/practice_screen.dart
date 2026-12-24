import 'package:flutter/material.dart';

import '../core/constants/app_constants.dart';
import '../data/seed_warmups.dart';
import '../state/app_state.dart';
import '../widgets/impromptu_timer_card.dart';
import '../widgets/warmup_routine_card.dart';
import 'outline_builder_screen.dart';

class PracticeScreen extends StatelessWidget {
  const PracticeScreen({super.key, required this.appState});

  final AppState appState;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final checkedCount = appState.checkedChecklistIds.length;
    final totalCount = appState.checklist.length;
    final progress = appState.checklistProgress;

    final hasOutline = !appState.speechOutline.isEmpty;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
      children: [
        const WarmupRoutineCard(warmups: seedWarmups),
        const SizedBox(height: 14),
        Card(
          clipBehavior: Clip.antiAlias,
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 6,
            ),
            leading: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: scheme.primaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.edit_note_rounded,
                color: scheme.onPrimaryContainer,
                size: 22,
              ),
            ),
            title: const Text(
              'Speech Outline Builder',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            subtitle: Text(
              hasOutline
                  ? (appState.speechOutline.title.trim().isNotEmpty
                      ? 'Draft: ${appState.speechOutline.title.trim()}'
                      : 'Saved draft ready to review')
                  : 'Plan a Hook, 3 Key Points, and Close',
            ),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => OutlineBuilderScreen(appState: appState),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 16),
        ImpromptuTimerCard(
          prompts: appState.prompts,
          completedSessions: appState.practiceSessions,
          onSessionCompleted: appState.recordPracticeSession,
        ),
        const SizedBox(height: 22),
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Speech Readiness Checklist',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    '$checkedCount of $totalCount steps completed',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            if (checkedCount > 0)
              TextButton.icon(
                onPressed: appState.resetChecklist,
                icon: const Icon(Icons.refresh_rounded, size: 18),
                label: const Text('Reset'),
              ),
          ],
        ),
        const SizedBox(height: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: progress.clamp(0.0, 1.0),
            minHeight: 8,
          ),
        ),
        const SizedBox(height: 16),
        ...AppConstants.checklistPhases.map((phase) {
          final items =
              appState.checklist.where((item) => item.phase == phase).toList();
          if (items.isEmpty) return const SizedBox.shrink();

          return Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Card(
              clipBehavior: Clip.antiAlias,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    color: scheme.surfaceContainerHighest.withValues(alpha: 0.6),
                    child: Text(
                      phase,
                      style: theme.textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: scheme.primary,
                      ),
                    ),
                  ),
                  ...items.map((item) {
                    final checked = appState.isChecklistChecked(item.id);
                    return CheckboxListTile(
                      value: checked,
                      onChanged: (_) => appState.toggleChecklistItem(item.id),
                      controlAffinity: ListTileControlAffinity.leading,
                      title: Text(
                        item.title,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          decoration:
                              checked ? TextDecoration.lineThrough : null,
                          color: checked ? scheme.onSurfaceVariant : null,
                        ),
                      ),
                      subtitle: Text(item.description),
                    );
                  }),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}
