import 'package:flutter/material.dart';
import '../models/operating_system.dart';
import '../data/operating_systems.dart';

class OSDropdown extends StatelessWidget {
  final OSFamily? selectedFamily;
  final OperatingSystem? selectedOS;
  final ValueChanged<OSFamily> onFamilyChanged;
  final ValueChanged<OperatingSystem> onOSChanged;

  const OSDropdown({
    super.key,
    this.selectedFamily,
    this.selectedOS,
    required this.onFamilyChanged,
    required this.onOSChanged,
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
            Text('Target OS', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            DropdownButtonFormField<OSFamily>(
              value: selectedFamily,
              decoration: const InputDecoration(
                labelText: 'OS Family',
                border: OutlineInputBorder(),
                isDense: true,
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              ),
              items: allOSFamilies
                  .map((f) => DropdownMenuItem(
                        value: f,
                        child: Text(f.name, overflow: TextOverflow.ellipsis),
                      ))
                  .toList(),
              onChanged: (family) {
                if (family != null) {
                  onFamilyChanged(family);
                }
              },
            ),
            if (selectedFamily != null) ...[
              const SizedBox(height: 8),
              DropdownButtonFormField<OperatingSystem>(
                value: selectedOS,
                decoration: const InputDecoration(
                  labelText: 'Version',
                  border: OutlineInputBorder(),
                  isDense: true,
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                ),
                items: selectedFamily!.versions
                    .map((os) => DropdownMenuItem(
                          value: os,
                          child: Text(os.displayName,
                              overflow: TextOverflow.ellipsis),
                        ))
                    .toList(),
                onChanged: (os) {
                  if (os != null) {
                    onOSChanged(os);
                  }
                },
              ),
            ],
          ],
        ),
      ),
    );
  }
}
