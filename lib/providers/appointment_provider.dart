import 'package:flutter/material.dart';
import 'package:appoinment/models/doctor.dart';
import 'package:appoinment/models/appointment.dart';
import 'package:appoinment/models/time_slot.dart';
import 'dart:math';

class AppointmentProvider with ChangeNotifier {
  List<Doctor> _doctors = [];
  List<Appointment> _appointments = [];
  List<Appointment> _waitlist = [];

  List<Doctor> get doctors => _doctors;
  List<Appointment> get appointments => _appointments;
  List<Appointment> get waitlist => _waitlist;

  // Get appointments by status
  List<Appointment> get upcomingAppointments =>
      _appointments
          .where((a) => a.status == AppointmentStatus.scheduled)
          .toList();

  List<Appointment> get completedAppointments =>
      _appointments
          .where((a) => a.status == AppointmentStatus.completed)
          .toList();

  // Initialize with sample data
  AppointmentProvider() {
    _initializeSampleData();
  }

  void _initializeSampleData() {
    _doctors = [
      Doctor(
        id: '1',
        name: 'Dr. Sarah Johnson',
        specialization: 'Cardiologist',
        imageUrl: 'https://i.pravatar.cc/150?img=1',
        rating: 4.8,
        experience: 15,
        availableDays: ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday'],
        startTime: '09:00',
        endTime: '17:00',
        avgConsultationTime: 20,
        currentQueueLength: 3,
        isAvailable: true,
        hospital: 'City General Hospital',
        department: 'Cardiology',
      ),
      Doctor(
        id: '2',
        name: 'Dr. Michael Chen',
        specialization: 'Neurologist',
        imageUrl: 'https://i.pravatar.cc/150?img=12',
        rating: 4.9,
        experience: 20,
        availableDays: ['Monday', 'Wednesday', 'Friday'],
        startTime: '10:00',
        endTime: '18:00',
        avgConsultationTime: 25,
        currentQueueLength: 2,
        isAvailable: true,
        hospital: 'City General Hospital',
        department: 'Neurology',
      ),
      Doctor(
        id: '3',
        name: 'Dr. Emily Rodriguez',
        specialization: 'Pediatrician',
        imageUrl: 'https://i.pravatar.cc/150?img=5',
        rating: 4.7,
        experience: 12,
        availableDays: ['Monday', 'Tuesday', 'Thursday', 'Friday', 'Saturday'],
        startTime: '08:00',
        endTime: '16:00',
        avgConsultationTime: 15,
        currentQueueLength: 5,
        isAvailable: true,
        hospital: 'Children\'s Medical Center',
        department: 'Pediatrics',
      ),
      Doctor(
        id: '4',
        name: 'Dr. James Wilson',
        specialization: 'Orthopedic Surgeon',
        imageUrl: 'https://i.pravatar.cc/150?img=13',
        rating: 4.6,
        experience: 18,
        availableDays: ['Tuesday', 'Wednesday', 'Thursday', 'Friday'],
        startTime: '09:00',
        endTime: '17:00',
        avgConsultationTime: 30,
        currentQueueLength: 1,
        isAvailable: true,
        hospital: 'Orthopedic Specialty Center',
        department: 'Orthopedics',
      ),
      Doctor(
        id: '5',
        name: 'Dr. Priya Sharma',
        specialization: 'Dermatologist',
        imageUrl: 'https://i.pravatar.cc/150?img=9',
        rating: 4.9,
        experience: 10,
        availableDays: [
          'Monday',
          'Tuesday',
          'Wednesday',
          'Thursday',
          'Friday',
          'Saturday',
        ],
        startTime: '10:00',
        endTime: '19:00',
        avgConsultationTime: 20,
        currentQueueLength: 4,
        isAvailable: true,
        hospital: 'Skin Care Clinic',
        department: 'Dermatology',
      ),
    ];

    notifyListeners();
  }

  // Generate AI-based time slot recommendations
  List<TimeSlot> generateTimeSlots(Doctor doctor, DateTime date) {
    List<TimeSlot> slots = [];
    final random = Random();

    // Parse doctor's working hours
    final startHour = int.parse(doctor.startTime.split(':')[0]);
    final endHour = int.parse(doctor.endTime.split(':')[0]);

    for (int hour = startHour; hour < endHour; hour++) {
      for (int minute = 0; minute < 60; minute += 30) {
        final time =
            '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';
        final currentBookings = random.nextInt(3);
        final maxCapacity = 3;
        final estimatedWait = currentBookings * doctor.avgConsultationTime;

        // AI Score calculation based on multiple factors
        double aiScore = 100.0;

        // Reduce score based on current bookings
        aiScore -= (currentBookings / maxCapacity) * 30;

        // Reduce score for early morning or late evening
        if (hour < 9 || hour > 17) aiScore -= 15;

        // Increase score for mid-morning and mid-afternoon
        if (hour >= 10 && hour <= 11) aiScore += 10;
        if (hour >= 14 && hour <= 16) aiScore += 10;

        // Reduce score based on wait time
        aiScore -= (estimatedWait / 60) * 10;

        // Add some randomness for variety
        aiScore += random.nextDouble() * 10 - 5;

        // Clamp score between 0-100
        aiScore = aiScore.clamp(0, 100);

        String reason = _getRecommendationReason(
          aiScore,
          currentBookings,
          maxCapacity,
          hour,
        );

        slots.add(
          TimeSlot(
            time: time,
            isAvailable: currentBookings < maxCapacity,
            currentBookings: currentBookings,
            maxCapacity: maxCapacity,
            estimatedWaitTime: estimatedWait,
            aiScore: aiScore,
            recommendationReason: reason,
          ),
        );
      }
    }

    // Sort by AI score (highest first)
    slots.sort((a, b) => b.aiScore.compareTo(a.aiScore));

    return slots;
  }

  String _getRecommendationReason(
    double score,
    int bookings,
    int capacity,
    int hour,
  ) {
    if (score >= 80) {
      return 'Optimal time with minimal wait';
    } else if (score >= 60) {
      return 'Good availability, short wait time';
    } else if (bookings >= capacity * 0.8) {
      return 'Almost full, longer wait expected';
    } else if (hour < 9) {
      return 'Early morning slot';
    } else if (hour > 17) {
      return 'Evening slot, may have delays';
    } else {
      return 'Available but may have moderate wait';
    }
  }

  // Book an appointment
  void bookAppointment(Appointment appointment) {
    // Check for no-show prediction
    final predictedNoShow = _predictNoShow(appointment);

    final newAppointment = appointment.copyWith(
      isNoShowPredicted: predictedNoShow,
      noShowProbability: predictedNoShow ? 0.7 : 0.2,
    );

    // Handle priority
    if (appointment.priority == PriorityLevel.emergency ||
        appointment.priority == PriorityLevel.urgent) {
      // Insert at the beginning for high priority
      _appointments.insert(0, newAppointment);
    } else {
      _appointments.add(newAppointment);
    }

    // Update queue positions
    _updateQueuePositions();

    notifyListeners();
  }

  // Predict no-show using simple heuristics
  bool _predictNoShow(Appointment appointment) {
    final random = Random();

    // Higher probability for normal priority
    if (appointment.priority == PriorityLevel.normal) {
      return random.nextDouble() > 0.7; // 30% chance
    }

    // Lower probability for urgent/emergency
    return random.nextDouble() > 0.9; // 10% chance
  }

  // Update queue positions for all appointments
  void _updateQueuePositions() {
    final scheduled =
        _appointments
            .where((a) => a.status == AppointmentStatus.scheduled)
            .toList();

    for (int i = 0; i < scheduled.length; i++) {
      final index = _appointments.indexOf(scheduled[i]);
      _appointments[index] = scheduled[i].copyWith(
        queuePosition: i + 1,
        estimatedWaitTime: i * scheduled[i].doctor.avgConsultationTime,
      );
    }
  }

  // Reschedule appointment
  void rescheduleAppointment(
    String appointmentId,
    DateTime newDate,
    String newTime,
  ) {
    final index = _appointments.indexWhere((a) => a.id == appointmentId);
    if (index != -1) {
      _appointments[index] = _appointments[index].copyWith(
        scheduledDate: newDate,
        scheduledTime: newTime,
        status: AppointmentStatus.rescheduled,
      );
      _updateQueuePositions();
      notifyListeners();
    }
  }

  // Cancel appointment
  void cancelAppointment(String appointmentId) {
    final index = _appointments.indexWhere((a) => a.id == appointmentId);
    if (index != -1) {
      _appointments[index] = _appointments[index].copyWith(
        status: AppointmentStatus.cancelled,
      );

      // Fill slot from waitlist
      _fillFromWaitlist(_appointments[index].doctor.id);

      _updateQueuePositions();
      notifyListeners();
    }
  }

  // Add to waitlist
  void addToWaitlist(Appointment appointment) {
    _waitlist.add(appointment.copyWith(status: AppointmentStatus.waitlisted));
    notifyListeners();
  }

  // Fill slot from waitlist
  void _fillFromWaitlist(String doctorId) {
    final waitlistForDoctor =
        _waitlist.where((a) => a.doctor.id == doctorId).toList();

    if (waitlistForDoctor.isNotEmpty) {
      final firstInLine = waitlistForDoctor.first;
      _waitlist.remove(firstInLine);

      _appointments.add(
        firstInLine.copyWith(status: AppointmentStatus.scheduled),
      );

      _updateQueuePositions();
    }
  }

  // Mark appointment as completed
  void completeAppointment(String appointmentId) {
    final index = _appointments.indexWhere((a) => a.id == appointmentId);
    if (index != -1) {
      _appointments[index] = _appointments[index].copyWith(
        status: AppointmentStatus.completed,
        completedAt: DateTime.now(),
      );
      _updateQueuePositions();
      notifyListeners();
    }
  }

  // Search doctors
  List<Doctor> searchDoctors(String query) {
    if (query.isEmpty) return _doctors;

    return _doctors.where((doctor) {
      return doctor.name.toLowerCase().contains(query.toLowerCase()) ||
          doctor.specialization.toLowerCase().contains(query.toLowerCase()) ||
          doctor.department.toLowerCase().contains(query.toLowerCase());
    }).toList();
  }

  // Get doctor by ID
  Doctor? getDoctorById(String id) {
    try {
      return _doctors.firstWhere((d) => d.id == id);
    } catch (e) {
      return null;
    }
  }
}
