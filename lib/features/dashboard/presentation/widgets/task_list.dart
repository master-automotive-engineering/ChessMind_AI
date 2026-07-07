import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/chess_mind_colors.dart';
import '../../application/dashboard_provider.dart';
import '../../domain/models/user_stats.dart';

class TaskList extends ConsumerWidget {
  const TaskList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasks = ref.watch(dailyTasksSelector);
    final notifier = ref.read(dashboardProvider.notifier);

    return Container(
      decoration: BoxDecoration(
        color: ChessMindColors.surfaceCard,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: ChessMindColors.glassWhite.withOpacity(0.1),
          width: 1,
        ),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Today's Tasks",
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '${tasks.where((t) => t.isCompleted).length}/${tasks.length}',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: ChessMindColors.accentGold,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (tasks.isEmpty)
            const _EmptyTasks()
          else
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: tasks.length,
              separatorBuilder: (context, index) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final task = tasks[index];
                return _TaskTile(
                  task: task,
                  onToggle: () => notifier.completeTask(task.id),
                );
              },
            ),
        ],
      ),
    );
  }
}

class _TaskTile extends StatelessWidget {
  final DailyTask task;
  final VoidCallback onToggle;

  const _TaskTile({required this.task, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key(task.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 16),
        decoration: BoxDecoration(
          color: ChessMindColors.success.withOpacity(0.2),
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Icon(Icons.check, color: ChessMindColors.success),
      ),
      onDismissed: (_) => onToggle(),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: task.isCompleted
              ? ChessMindColors.success.withOpacity(0.1)
              : ChessMindColors.surfaceElevated,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: task.isCompleted
                ? ChessMindColors.success.withOpacity(0.3)
                : ChessMindColors.glassWhite.withOpacity(0.1),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            GestureDetector(
              onTap: onToggle,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: task.isCompleted
                      ? ChessMindColors.success
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(
                    color: task.isCompleted
                        ? ChessMindColors.success
                        : ChessMindColors.textMuted,
                    width: 2,
                  ),
                ),
                child: task.isCompleted
                    ? const Icon(
                        Icons.check,
                        size: 16,
                        color: Colors.white,
                      )
                    : null,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.title,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      decoration:
                          task.isCompleted ? TextDecoration.lineThrough : null,
                      color: task.isCompleted
                          ? ChessMindColors.textMuted
                          : ChessMindColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      _TaskTypeChip(type: task.type),
                      const SizedBox(width: 8),
                      Text(
                        '+${task.xpReward} XP',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: ChessMindColors.accentGold,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TaskTypeChip extends StatelessWidget {
  final TaskType type;

  const _TaskTypeChip({required this.type});

  @override
  Widget build(BuildContext context) {
    IconData icon;
    Color color;

    switch (type) {
      case TaskType.tactics:
        icon = Icons.psychology;
        color = ChessMindColors.info;
        break;
      case TaskType.opening:
        icon = Icons.book;
        color = ChessMindColors.warning;
        break;
      case TaskType.endgame:
        icon = Icons.chess_pawn;
        color = ChessMindColors.success;
        break;
      case TaskType.gameAnalysis:
        icon: Icons.analytics;
        color = ChessMindColors.error;
        break;
      case TaskType.blindfold:
        icon = Icons.visibility_off;
        color = ChessMindColors.blunder;
        break;
      case TaskType.lesson:
        icon = Icons.school;
        color = ChessMindColors.accentGold;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Icon(icon, size: 12, color: color),
    );
  }
}

class _EmptyTasks extends StatelessWidget {
  const _EmptyTasks();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Icon(
            Icons.celebration_outlined,
            size: 48,
            color: ChessMindColors.textMuted,
          ),
          const SizedBox(height: 12),
          Text(
            'All tasks completed!',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: ChessMindColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
