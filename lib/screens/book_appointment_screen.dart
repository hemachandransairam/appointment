import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:uuid/uuid.dart';
import 'package:appoinment/constants/app_theme.dart';
import 'package:appoinment/models/doctor.dart';
import 'package:appoinment/models/appointment.dart';
import 'package:appoinment/models/time_slot.dart';
import 'package:appoinment/providers/appointment_provider.dart';

class BookAppointmentScreen extends StatefulWidget {
  final Doctor doctor;

  const BookAppointmentScreen({super.key, required this.doctor});

  @override
  State<BookAppointmentScreen> createState() => _BookAppointmentScreenState();
}

class _BookAppointmentScreenState extends State<BookAppointmentScreen> {
  DateTime _selectedDate = DateTime.now();
  TimeSlot? _selectedSlot;
  PriorityLevel _selectedPriority = PriorityLevel.normal;
  final TextEditingController _symptomsController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppointmentProvider>(context, listen: false);
    final slots = provider.generateTimeSlots(widget.doctor, _selectedDate);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Book Appointment'),
        leading: IconButton(
          icon: const FaIcon(FontAwesomeIcons.arrowLeft, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Doctor Info Card
            Container(
              margin: const EdgeInsets.all(AppSpacing.lg),
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(AppBorderRadius.lg),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(AppBorderRadius.md),
                      color: Colors.white,
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(AppBorderRadius.md),
                      child: Image.network(
                        widget.doctor.imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return const Center(
                            child: FaIcon(
                              FontAwesomeIcons.userDoctor,
                              color: AppColors.primary,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.doctor.name,
                          style: AppTextStyles.h4.copyWith(
                            color: AppColors.textWhite,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          widget.doctor.specialization,
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: AppColors.textWhite.withOpacity(0.9),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Row(
                          children: [
                            const FaIcon(
                              FontAwesomeIcons.solidStar,
                              color: AppColors.warning,
                              size: 14,
                            ),
                            const SizedBox(width: AppSpacing.xs),
                            Text(
                              '${widget.doctor.rating} • ${widget.doctor.experience} years',
                              style: AppTextStyles.bodySmall.copyWith(
                                color: AppColors.textWhite,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn().slideY(),

            // Patient Name
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Patient Name', style: AppTextStyles.h4),
                  const SizedBox(height: AppSpacing.sm),
                  TextField(
                    controller: _nameController,
                    decoration: const InputDecoration(
                      hintText: 'Enter your name',
                      prefixIcon: Padding(
                        padding: EdgeInsets.all(AppSpacing.md),
                        child: FaIcon(FontAwesomeIcons.user, size: 20),
                      ),
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(delay: 100.ms).slideX(),

            const SizedBox(height: AppSpacing.lg),

            // Priority Selection
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Priority Level', style: AppTextStyles.h4),
                  const SizedBox(height: AppSpacing.sm),
                  Row(
                    children: [
                      Expanded(
                        child: _buildPriorityChip(
                          PriorityLevel.normal,
                          'Normal',
                          FontAwesomeIcons.check,
                          AppColors.normal,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: _buildPriorityChip(
                          PriorityLevel.urgent,
                          'Urgent',
                          FontAwesomeIcons.clock,
                          AppColors.urgent,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: _buildPriorityChip(
                          PriorityLevel.emergency,
                          'Emergency',
                          FontAwesomeIcons.triangleExclamation,
                          AppColors.emergency,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ).animate().fadeIn(delay: 200.ms).slideX(),

            const SizedBox(height: AppSpacing.lg),

            // Calendar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Select Date', style: AppTextStyles.h4),
                  const SizedBox(height: AppSpacing.sm),
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(AppBorderRadius.lg),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.shadowLight,
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: TableCalendar(
                      firstDay: DateTime.now(),
                      lastDay: DateTime.now().add(const Duration(days: 90)),
                      focusedDay: _selectedDate,
                      selectedDayPredicate:
                          (day) => isSameDay(_selectedDate, day),
                      onDaySelected: (selectedDay, focusedDay) {
                        setState(() {
                          _selectedDate = selectedDay;
                          _selectedSlot = null;
                        });
                      },
                      calendarStyle: CalendarStyle(
                        selectedDecoration: const BoxDecoration(
                          gradient: AppColors.primaryGradient,
                          shape: BoxShape.circle,
                        ),
                        todayDecoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(0.3),
                          shape: BoxShape.circle,
                        ),
                        markerDecoration: const BoxDecoration(
                          color: AppColors.accent,
                          shape: BoxShape.circle,
                        ),
                      ),
                      headerStyle: const HeaderStyle(
                        formatButtonVisible: false,
                        titleCentered: true,
                      ),
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(delay: 300.ms).slideY(),

            const SizedBox(height: AppSpacing.lg),

            // AI Recommended Slots
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const FaIcon(
                        FontAwesomeIcons.wandMagicSparkles,
                        color: AppColors.primary,
                        size: 20,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Text('AI Recommended Slots', style: AppTextStyles.h4),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          childAspectRatio: 1.2,
                          crossAxisSpacing: AppSpacing.sm,
                          mainAxisSpacing: AppSpacing.sm,
                        ),
                    itemCount: slots.length > 12 ? 12 : slots.length,
                    itemBuilder: (context, index) {
                      final slot = slots[index];
                      final isSelected = _selectedSlot == slot;

                      return GestureDetector(
                        onTap:
                            slot.isAvailable
                                ? () {
                                  setState(() {
                                    _selectedSlot = slot;
                                  });
                                }
                                : null,
                        child: Container(
                          decoration: BoxDecoration(
                            gradient:
                                isSelected ? AppColors.primaryGradient : null,
                            color:
                                isSelected
                                    ? null
                                    : slot.isAvailable
                                    ? AppColors.surface
                                    : AppColors.background,
                            borderRadius: BorderRadius.circular(
                              AppBorderRadius.md,
                            ),
                            border: Border.all(
                              color:
                                  isSelected
                                      ? Colors.transparent
                                      : slot.aiScore >= 80
                                      ? AppColors.success
                                      : slot.aiScore >= 60
                                      ? AppColors.info
                                      : AppColors.textTertiary,
                              width: 2,
                            ),
                            boxShadow:
                                isSelected
                                    ? [
                                      BoxShadow(
                                        color: AppColors.primary.withOpacity(
                                          0.3,
                                        ),
                                        blurRadius: 10,
                                        offset: const Offset(0, 4),
                                      ),
                                    ]
                                    : null,
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                slot.time,
                                style: AppTextStyles.bodyMedium.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color:
                                      isSelected
                                          ? AppColors.textWhite
                                          : slot.isAvailable
                                          ? AppColors.textPrimary
                                          : AppColors.textSecondary,
                                ),
                              ),
                              const SizedBox(height: AppSpacing.xs),
                              if (slot.aiScore >= 80)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: AppSpacing.xs,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color:
                                        isSelected
                                            ? Colors.white.withOpacity(0.2)
                                            : AppColors.success.withOpacity(
                                              0.1,
                                            ),
                                    borderRadius: BorderRadius.circular(
                                      AppBorderRadius.sm,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      FaIcon(
                                        FontAwesomeIcons.star,
                                        size: 8,
                                        color:
                                            isSelected
                                                ? AppColors.textWhite
                                                : AppColors.success,
                                      ),
                                      const SizedBox(width: 2),
                                      Text(
                                        'Best',
                                        style: TextStyle(
                                          fontSize: 10,
                                          color:
                                              isSelected
                                                  ? AppColors.textWhite
                                                  : AppColors.success,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              if (!slot.isAvailable)
                                Text(
                                  'Full',
                                  style: AppTextStyles.caption.copyWith(
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ).animate().fadeIn(delay: (400 + index * 50).ms).scale();
                    },
                  ),
                ],
              ),
            ),

            if (_selectedSlot != null) ...[
              const SizedBox(height: AppSpacing.md),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                child:
                    Container(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      decoration: BoxDecoration(
                        color: AppColors.info.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(AppBorderRadius.md),
                        border: Border.all(
                          color: AppColors.info.withOpacity(0.3),
                        ),
                      ),
                      child: Row(
                        children: [
                          const FaIcon(
                            FontAwesomeIcons.lightbulb,
                            color: AppColors.info,
                            size: 20,
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _selectedSlot!.recommendationReason,
                                  style: AppTextStyles.bodySmall.copyWith(
                                    color: AppColors.info,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: AppSpacing.xs),
                                Text(
                                  'Estimated wait: ~${_selectedSlot!.estimatedWaitTime} mins',
                                  style: AppTextStyles.caption.copyWith(
                                    color: AppColors.info,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ).animate().fadeIn().slideY(),
              ),
            ],

            const SizedBox(height: AppSpacing.lg),

            // Symptoms
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Symptoms / Reason', style: AppTextStyles.h4),
                  const SizedBox(height: AppSpacing.sm),
                  TextField(
                    controller: _symptomsController,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      hintText: 'Describe your symptoms...',
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(delay: 500.ms).slideX(),

            const SizedBox(height: AppSpacing.xl),

            // Book Button
            Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed:
                      _selectedSlot != null &&
                              _nameController.text.isNotEmpty &&
                              _symptomsController.text.isNotEmpty
                          ? () => _bookAppointment(context)
                          : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: AppColors.textWhite,
                    disabledBackgroundColor: AppColors.textTertiary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppBorderRadius.md),
                    ),
                  ),
                  child: const Text(
                    'Book Appointment',
                    style: AppTextStyles.button,
                  ),
                ),
              ),
            ).animate().fadeIn(delay: 600.ms).slideY(),
          ],
        ),
      ),
    );
  }

  Widget _buildPriorityChip(
    PriorityLevel priority,
    String label,
    IconData icon,
    Color color,
  ) {
    final isSelected = _selectedPriority == priority;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedPriority = priority;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.md,
        ),
        decoration: BoxDecoration(
          color: isSelected ? color : AppColors.surface,
          borderRadius: BorderRadius.circular(AppBorderRadius.md),
          border: Border.all(
            color: isSelected ? color : AppColors.textTertiary,
            width: 2,
          ),
        ),
        child: Column(
          children: [
            FaIcon(
              icon,
              color: isSelected ? AppColors.textWhite : color,
              size: 20,
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              label,
              style: AppTextStyles.bodySmall.copyWith(
                color: isSelected ? AppColors.textWhite : AppColors.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _bookAppointment(BuildContext context) {
    final provider = Provider.of<AppointmentProvider>(context, listen: false);
    final uuid = const Uuid();

    final appointment = Appointment(
      id: uuid.v4(),
      patientId: 'patient_1',
      patientName: _nameController.text,
      doctor: widget.doctor,
      scheduledDate: _selectedDate,
      scheduledTime: _selectedSlot!.time,
      status: AppointmentStatus.scheduled,
      priority: _selectedPriority,
      symptoms: _symptomsController.text,
      tokenNumber: DateTime.now().millisecondsSinceEpoch % 1000,
      queuePosition: 0,
      estimatedWaitTime: _selectedSlot!.estimatedWaitTime,
      isNoShowPredicted: false,
      noShowProbability: 0.0,
      createdAt: DateTime.now(),
    );

    provider.bookAppointment(appointment);

    // Show success dialog
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppBorderRadius.lg),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  decoration: const BoxDecoration(
                    gradient: AppColors.successGradient,
                    shape: BoxShape.circle,
                  ),
                  child: const FaIcon(
                    FontAwesomeIcons.check,
                    color: AppColors.textWhite,
                    size: 48,
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Text(
                  'Appointment Booked!',
                  style: AppTextStyles.h3,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  'Your appointment has been successfully scheduled.',
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.lg),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: AppColors.textWhite,
                    ),
                    child: const Text('Done'),
                  ),
                ),
              ],
            ),
          ),
    );
  }

  @override
  void dispose() {
    _symptomsController.dispose();
    _nameController.dispose();
    super.dispose();
  }
}
