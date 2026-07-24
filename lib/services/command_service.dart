class CommandEntry {
  final String osName;
  final String request;
  final String command;
  final DateTime timestamp;

  CommandEntry({
    required this.osName,
    required this.request,
    required this.command,
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();

  CommandEntry copyWith({String? osName, String? request, String? command}) =>
      CommandEntry(
        osName: osName ?? this.osName,
        request: request ?? this.request,
        command: command ?? this.command,
        timestamp: timestamp,
      );
}

class CommandService {
  final List<CommandEntry> _history = [];

  List<CommandEntry> get history => List.unmodifiable(_history);

  void addEntry(CommandEntry entry) {
    _history.insert(0, entry);
  }

  void clearHistory() {
    _history.clear();
  }
}
