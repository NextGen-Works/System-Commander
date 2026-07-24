import 'package:flutter/material.dart';
import '../services/command_service.dart';

class HistoryPanel extends StatelessWidget {
  final List<CommandEntry> history;
  final ValueChanged<CommandEntry> onSelect;
  final VoidCallback onClear;

  const HistoryPanel({
    super.key,
    required this.history,
    required this.onSelect,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text('History', style: theme.textTheme.titleSmall),
                const Spacer(),
                if (history.isNotEmpty)
                  TextButton.icon(
                    onPressed: onClear,
                    icon: const Icon(Icons.delete_sweep, size: 16),
                    label: const Text('Clear'),
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 4),
            Expanded(
              child: history.isEmpty
                  ? Center(
                      child: Text('No history yet',
                          style: TextStyle(color: theme.disabledColor)),
                    )
                  : ListView.separated(
                      itemCount: history.length,
                      separatorBuilder: (_, __) => const Divider(height: 1),
                      itemBuilder: (context, index) {
                        final entry = history[index];
                        return ListTile(
                          dense: true,
                          title: Text(
                            entry.request,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 13),
                          ),
                          subtitle: Text(
                            '${entry.osName}  |  ${_formatTime(entry.timestamp)}',
                            style: const TextStyle(fontSize: 11),
                          ),
                          onTap: () => onSelect(entry),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatTime(DateTime dt) {
    final now = DateTime.now();
    final diff = now.difference(dt);
    if (diff.inMinutes < 1) return 'just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    return '${diff.inDays}d ago';
  }
}
