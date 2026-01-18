import 'package:appoinment/models/doctor.dart';

enum AppointmentStatus {
  scheduled,
  inProgress,
  completed,
  cancelled,
  rescheduled,
  noShow,
  waitlisted,
}

enum PriorityLevel { emergency, urgent, normal }

class Appointment {
  final String id;
  final String patientId;
  final String patientName;
  final Doctor doctor;
  final DateTime scheduledDate;
  final String scheduledTime;
  final AppointmentStatus status;
  final PriorityLevel priority;
  final String symptoms;
  final int tokenNumber;
  final int queuePosition;
  final int estimatedWaitTime; // minutes
  final bool isNoShowPredicted;
  final double noShowProbability;
  final DateTime createdAt;
  final DateTime? completedAt;
  final String? notes;

  Appointment({
    required this.id,
    required this.patientId,
    required this.patientName,
    required this.doctor,
    required this.scheduledDate,
    required this.scheduledTime,
    required this.status,
    required this.priority,
    required this.symptoms,
    required this.tokenNumber,
    required this.queuePosition,
    required this.estimatedWaitTime,
    required this.isNoShowPredicted,
    required this.noShowProbability,
    required this.createdAt,
    this.completedAt,
    this.notes,
  });

  // Get priority color
  String get priorityColor {
    switch (priority) {
      case PriorityLevel.emergency:
        return '#FF3B30';
      case PriorityLevel.urgent:
        return '#FF9500';
      case PriorityLevel.normal:
        return '#34C759';
    }
  }

  // Get status color
  String get statusColor {
    switch (status) {
      case AppointmentStatus.scheduled:
        return '#007AFF';
      case AppointmentStatus.inProgress:
        return '#FF9500';
      case AppointmentStatus.completed:
        return '#34C759';
      case AppointmentStatus.cancelled:
        return '#FF3B30';
      case AppointmentStatus.rescheduled:
        return '#5856D6';
      case AppointmentStatus.noShow:
        return '#8E8E93';
      case AppointmentStatus.waitlisted:
        return '#AF52DE';
    }
  }

  Appointment copyWith({
    String? id,
    String? patientId,
    String? patientName,
    Doctor? doctor,
    DateTime? scheduledDate,
    String? scheduledTime,
    AppointmentStatus? status,
    PriorityLevel? priority,
    String? symptoms,
    int? tokenNumber,
    int? queuePosition,
    int? estimatedWaitTime,
    bool? isNoShowPredicted,
    double? noShowProbability,
    DateTime? createdAt,
    DateTime? completedAt,
    String? notes,
  }) {
    return Appointment(
      id: id ?? this.id,
      patientId: patientId ?? this.patientId,
      patientName: patientName ?? this.patientName,
      doctor: doctor ?? this.doctor,
      scheduledDate: scheduledDate ?? this.scheduledDate,
      scheduledTime: scheduledTime ?? this.scheduledTime,
      status: status ?? this.status,
      priority: priority ?? this.priority,
      symptoms: symptoms ?? this.symptoms,
      tokenNumber: tokenNumber ?? this.tokenNumber,
      queuePosition: queuePosition ?? this.queuePosition,
      estimatedWaitTime: estimatedWaitTime ?? this.estimatedWaitTime,
      isNoShowPredicted: isNoShowPredicted ?? this.isNoShowPredicted,
      noShowProbability: noShowProbability ?? this.noShowProbability,
      createdAt: createdAt ?? this.createdAt,
      completedAt: completedAt ?? this.completedAt,
      notes: notes ?? this.notes,
    );
  }
}
