enum MissionStatus {
  pending('pending'),
  completed('completed'),
  unknown('unknown');

  final String value;
  const MissionStatus(this.value);

  static MissionStatus fromString(String? status) {
    return MissionStatus.values.firstWhere(
      (e) => e.value == status?.toLowerCase(),
      orElse: () => MissionStatus.unknown,
    );
  }
}
