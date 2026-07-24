import 'package:flutter/material.dart';

class CommandInput extends StatelessWidget {
  final TextEditingController controller;
  final bool isLoading;
  final bool canGenerate;
  final VoidCallback onGenerate;

  const CommandInput({
    super.key,
    required this.controller,
    required this.isLoading,
    required this.canGenerate,
    required this.onGenerate,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('What do you want to do?',
                style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            TextField(
              controller: controller,
              maxLines: 4,
              minLines: 4,
              decoration: const InputDecoration(
                hintText:
                    'e.g. "list all running processes", "check disk space", "find large files"...',
                border: OutlineInputBorder(),
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: canGenerate && !isLoading ? onGenerate : null,
                icon: isLoading
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.auto_fix_high),
                label: Text(isLoading ? 'Generating...' : 'Generate Command'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
