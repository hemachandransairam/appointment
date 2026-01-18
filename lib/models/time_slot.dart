class TimeSlot {
  final String time;
  final bool isAvailable;
  final int currentBookings;
  final int maxCapacity;
  final int estimatedWaitTime;
  final double aiScore; // AI recommendation score (0-100)
  final String recommendationReason;

  TimeSlot({
    required this.time,
    required this.isAvailable,
    required this.currentBookings,
    required this.maxCapacity,
    required this.estimatedWaitTime,
    required this.aiScore,
    required this.recommendationReason,
  });

  // Get slot status
  String get status {
    if (!isAvailable) return 'Unavailable';
    if (currentBookings >= maxCapacity) return 'Full';
    if (currentBookings >= maxCapacity * 0.8) return 'Almost Full';
    return 'Available';
  }

  // Get recommendation level
  String get recommendationLevel {
    if (aiScore >= 80) return 'Highly Recommended';
    if (aiScore >= 60) return 'Recommended';
    if (aiScore >= 40) return 'Available';
    return 'Not Recommended';
  }

  // Get color based on AI score
  String get scoreColor {
    if (aiScore >= 80) return '#34C759';
    if (aiScore >= 60) return '#30D158';
    if (aiScore >= 40) return '#FF9500';
    return '#FF3B30';
  }
}
