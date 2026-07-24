import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class OutputPanel extends StatelessWidget {
  final String command;
  final String error;

  const OutputPanel({
    super.key,
    this.command = '',
    this.error = '',
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hasContent = command.isNotEmpty || error.isNotEmpty;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text('Generated Command',
                    style: theme.textTheme.titleSmall),
                const Spacer(),
                if (command.isNotEmpty)
                  IconButton(
                    icon: const Icon(Icons.copy, size: 18),
                    tooltip: 'Copy to clipboard',
                    onPressed: () {
                      Clipboard.setData(ClipboardData(text: command));
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Command copied!'),
                          duration: Duration(seconds: 2),
                        ),
                      );
                    },
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Expanded(
              child: hasContent
                  ? Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: error.isNotEmpty
                            ? Colors.red.shade50
                            : Colors.grey.shade900,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: SingleChildScrollView(
                        child: SelectableText(
                          error.isNotEmpty ? error : command,
                          style: TextStyle(
                            fontFamily: 'monospace',
                            fontSize: 14,
                            color: error.isNotEmpty
                                ? Colors.red.shade800
                                : Colors.green.shade300,
                            height: 1.5,
                          ),
                        ),
                      ),
                    )
                  : Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.terminal,
                              size: 48, color: theme.disabledColor),
                          const SizedBox(height: 8),
                          Text(
                            'Your generated command\nwill appear here',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: theme.disabledColor),
                          ),
                        ],
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
