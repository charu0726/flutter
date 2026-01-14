class UsageModel {
  final String month;
  final int totalEvents;
  final int totalValue;

  UsageModel({
    required this.month,
    required this.totalEvents,
    required this.totalValue,
  });

  factory UsageModel.fromMap(Map<String, dynamic> map) {
    return UsageModel(
      month: map['month'],
      totalEvents: map['total_events'],
      totalValue: map['total_value'],
    );
  }
}
