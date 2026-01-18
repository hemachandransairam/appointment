class Doctor {
  final String id;
  final String name;
  final String specialization;
  final String imageUrl;
  final double rating;
  final int experience; // years
  final List<String> availableDays;
  final String startTime;
  final String endTime;
  final int avgConsultationTime; // minutes
  final int currentQueueLength;
  final bool isAvailable;
  final String hospital;
  final String department;

  Doctor({
    required this.id,
    required this.name,
    required this.specialization,
    required this.imageUrl,
    required this.rating,
    required this.experience,
    required this.availableDays,
    required this.startTime,
    required this.endTime,
    required this.avgConsultationTime,
    required this.currentQueueLength,
    required this.isAvailable,
    required this.hospital,
    required this.department,
  });

  // Calculate estimated wait time
  int get estimatedWaitTime => currentQueueLength * avgConsultationTime;

  // Check if doctor is available on a specific day
  bool isAvailableOnDay(String day) {
    return availableDays.contains(day);
  }

  factory Doctor.fromJson(Map<String, dynamic> json) {
    return Doctor(
      id: json['id'],
      name: json['name'],
      specialization: json['specialization'],
      imageUrl: json['imageUrl'],
      rating: json['rating'].toDouble(),
      experience: json['experience'],
      availableDays: List<String>.from(json['availableDays']),
      startTime: json['startTime'],
      endTime: json['endTime'],
      avgConsultationTime: json['avgConsultationTime'],
      currentQueueLength: json['currentQueueLength'],
      isAvailable: json['isAvailable'],
      hospital: json['hospital'],
      department: json['department'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'specialization': specialization,
      'imageUrl': imageUrl,
      'rating': rating,
      'experience': experience,
      'availableDays': availableDays,
      'startTime': startTime,
      'endTime': endTime,
      'avgConsultationTime': avgConsultationTime,
      'currentQueueLength': currentQueueLength,
      'isAvailable': isAvailable,
      'hospital': hospital,
      'department': department,
    };
  }
}
