class OSFamily {
  final String name;
  final IconType iconType;
  final List<OperatingSystem> versions;

  const OSFamily({
    required this.name,
    this.iconType = IconType.desktop,
    required this.versions,
  });
}

enum IconType { desktop, server, mobile, bsd }

class OperatingSystem {
  final String displayName;
  final String generationHint;

  const OperatingSystem({
    required this.displayName,
    this.generationHint = '',
  });
}
