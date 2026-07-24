import 'package:flutter/material.dart';
import '../services/lmstudio_service.dart';

class SettingsScreen extends StatefulWidget {
  final LMStudioService service;

  const SettingsScreen({super.key, required this.service});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late TextEditingController _endpointController;
  late TextEditingController _modelController;
  late TextEditingController _maxTokensController;
  late double _temperature;
  String _connectionStatus = '';
  Color _connectionColor = Colors.grey;
  List<String> _availableModels = [];

  @override
  void initState() {
    super.initState();
    final s = widget.service.settings;
    _endpointController = TextEditingController(text: s.endpoint);
    _modelController = TextEditingController(text: s.model);
    _maxTokensController = TextEditingController(text: s.maxTokens.toString());
    _temperature = s.temperature;
  }

  @override
  void dispose() {
    _endpointController.dispose();
    _modelController.dispose();
    _maxTokensController.dispose();
    super.dispose();
  }

  Future<void> _testConnection() async {
    setState(() {
      _connectionStatus = 'Testing...';
      _connectionColor = Colors.orange;
    });

    // Update endpoint temporarily for the test
    widget.service.settings.endpoint = _endpointController.text.trim();

    final success = await widget.service.testConnection();
    setState(() {
      if (success) {
        _connectionStatus = 'Connected!';
        _connectionColor = Colors.green;
        _fetchModels();
      } else {
        _connectionStatus = 'Connection failed';
        _connectionColor = Colors.red;
      }
    });
  }

  Future<void> _fetchModels() async {
    final models = await widget.service.fetchAvailableModels();
    setState(() {
      _availableModels = models;
      if (models.isNotEmpty && _modelController.text.isEmpty) {
        _modelController.text = models.first;
      }
    });
  }

  void _save() {
    final maxTokens = int.tryParse(_maxTokensController.text) ?? 500;
    widget.service.settings = LMStudioSettings(
      endpoint: _endpointController.text.trim(),
      model: _modelController.text.trim(),
      temperature: _temperature,
      maxTokens: maxTokens.clamp(1, 4096),
    );
    Navigator.of(context).pop(widget.service.settings);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('LMStudio Settings'),
        actions: [
          TextButton(
            onPressed: _save,
            child: const Text('Save'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('API Configuration',
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          TextField(
            controller: _endpointController,
            decoration: const InputDecoration(
              labelText: 'API Endpoint',
              hintText: 'http://localhost:1234/v1',
              border: OutlineInputBorder(),
              helperText: 'LMStudio API endpoint URL',
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _modelController,
                  decoration: InputDecoration(
                    labelText: 'Model Name',
                    hintText: 'Auto-select',
                    border: const OutlineInputBorder(),
                    helperText: 'Leave empty for auto',
                    suffixIcon: _availableModels.isNotEmpty
                        ? PopupMenuButton<String>(
                            icon: const Icon(Icons.arrow_drop_down),
                            onSelected: (m) =>
                                _modelController.text = m,
                            itemBuilder: (_) => _availableModels
                                .map((m) => PopupMenuItem(
                                      value: m,
                                      child: Text(m),
                                    ))
                                .toList(),
                          )
                        : null,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _maxTokensController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Max Tokens',
              hintText: '500',
              border: OutlineInputBorder(),
              helperText: 'Maximum response length (1-4096)',
            ),
          ),
          const SizedBox(height: 16),
          Text('Temperature: ${_temperature.toStringAsFixed(1)}',
              style: Theme.of(context).textTheme.bodyMedium),
          Slider(
            value: _temperature,
            min: 0.0,
            max: 2.0,
            divisions: 20,
            label: _temperature.toStringAsFixed(1),
            onChanged: (v) => setState(() => _temperature = v),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              ElevatedButton.icon(
                onPressed: _testConnection,
                icon: const Icon(Icons.wifi_tethering),
                label: const Text('Test Connection'),
              ),
              const SizedBox(width: 12),
              Row(
                children: [
                  Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: _connectionColor,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(_connectionStatus,
                      style: TextStyle(color: _connectionColor)),
                ],
              ),
            ],
          ),
          if (_availableModels.isNotEmpty) ...[
            const SizedBox(height: 16),
            Text('Available Models:',
                style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 4),
            ...(_availableModels.take(10).map((m) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Text(m, style: const TextStyle(fontSize: 13)),
                ))),
            if (_availableModels.length > 10)
              Text('...and ${_availableModels.length - 10} more',
                  style: const TextStyle(fontSize: 12, color: Colors.grey)),
          ],
        ],
      ),
    );
  }
}
