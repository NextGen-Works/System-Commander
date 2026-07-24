import 'package:flutter/material.dart';
import '../models/operating_system.dart';
import '../data/operating_systems.dart';
import '../services/lmstudio_service.dart';
import '../services/command_service.dart';
import '../widgets/os_dropdown.dart';
import '../widgets/command_input.dart';
import '../widgets/output_panel.dart';
import '../widgets/history_panel.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  final LMStudioService lmStudio;
  final CommandService commandService;

  const HomeScreen({
    super.key,
    required this.lmStudio,
    required this.commandService,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _requestController = TextEditingController();

  OSFamily? _selectedFamily;
  OperatingSystem? _selectedOS;
  String _generatedCommand = '';
  String _error = '';
  bool _isLoading = false;

  bool get _canGenerate =>
      _selectedFamily != null && _selectedOS != null &&
      _requestController.text.trim().isNotEmpty;

  @override
  void dispose() {
    _requestController.dispose();
    super.dispose();
  }

  Future<void> _generateCommand() async {
    if (!_canGenerate) return;

    setState(() {
      _isLoading = true;
      _error = '';
      _generatedCommand = '';
    });

    final command = await widget.lmStudio.generateCommand(
      osName: _selectedOS!.displayName,
      osHint: _selectedOS!.generationHint,
      userRequest: _requestController.text.trim(),
    );

    setState(() {
      _isLoading = false;
      if (command.startsWith('Error:')) {
        _error = command;
      } else {
        _generatedCommand = command;
        widget.commandService.addEntry(CommandEntry(
          osName: _selectedOS!.displayName,
          request: _requestController.text.trim(),
          command: command,
        ));
      }
    });
  }

  void _selectFromHistory(CommandEntry entry) {
    setState(() {
      _requestController.text = entry.request;
      for (final family in allOSFamilies) {
        for (final os in family.versions) {
          if (os.displayName == entry.osName) {
            _selectedFamily = family;
            _selectedOS = os;
            break;
          }
        }
        if (_selectedOS != null) break;
      }
    });
  }

  void _openSettings() async {
    final result = await Navigator.of(context).push<LMStudioSettings>(
      MaterialPageRoute(
        builder: (_) => SettingsScreen(service: widget.lmStudio),
      ),
    );
    if (result != null && mounted) {
      setState(() {
        widget.lmStudio.settings = result;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('System Commander'),
        centerTitle: true,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth > 700;
          if (isWide) {
            return _buildWideLayout();
          }
          return _buildNarrowLayout();
        },
      ),
      bottomNavigationBar: BottomAppBar(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              icon: const Icon(Icons.settings),
              tooltip: 'LMStudio Settings',
              onPressed: _openSettings,
            ),
            const SizedBox(width: 8),
            Text('LMStudio',
                style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      ),
    );
  }

  Widget _buildWideLayout() {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 3,
            child: Column(
              children: [
                OSDropdown(
                  selectedFamily: _selectedFamily,
                  selectedOS: _selectedOS,
                  onFamilyChanged: (f) => setState(() {
                    _selectedFamily = f;
                    _selectedOS = f.versions.isNotEmpty ? f.versions.first : null;
                  }),
                  onOSChanged: (os) => setState(() => _selectedOS = os),
                ),
                const SizedBox(height: 8),
                CommandInput(
                  controller: _requestController,
                  isLoading: _isLoading,
                  canGenerate: _canGenerate,
                  onGenerate: _generateCommand,
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: HistoryPanel(
                    history: widget.commandService.history,
                    onSelect: _selectFromHistory,
                    onClear: () => setState(() => widget.commandService.clearHistory()),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 3,
            child: OutputPanel(
              command: _generatedCommand,
              error: _error,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNarrowLayout() {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Column(
        children: [
          OSDropdown(
            selectedFamily: _selectedFamily,
            selectedOS: _selectedOS,
            onFamilyChanged: (f) => setState(() {
              _selectedFamily = f;
              _selectedOS = f.versions.isNotEmpty ? f.versions.first : null;
            }),
            onOSChanged: (os) => setState(() => _selectedOS = os),
          ),
          const SizedBox(height: 8),
          Expanded(
            flex: 2,
            child: CommandInput(
              controller: _requestController,
              isLoading: _isLoading,
              canGenerate: _canGenerate,
              onGenerate: _generateCommand,
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            flex: 3,
            child: OutputPanel(
              command: _generatedCommand,
              error: _error,
            ),
          ),
        ],
      ),
    );
  }
}
