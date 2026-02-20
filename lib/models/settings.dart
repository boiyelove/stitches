class SettingItem {
  final String title;
  final String subtitle;
  final SettingType type;

  const SettingItem({
    required this.title,
    required this.subtitle,
    required this.type,
  });
}

enum SettingType {
  location,
  concurrent,
  network,
  other,
}
