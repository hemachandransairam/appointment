import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart';
import 'package:appoinment/constants/app_theme.dart';
import 'package:appoinment/models/appointment.dart';

class UpcomingAppointmentCard extends StatelessWidget {
  final Appointment appointment;

  const UpcomingAppointmentCard({super.key, required this.appointment});

  Color _getPriorityColor() {
    switch (appointment.priority) {
      case PriorityLevel.emergency:
        return AppColors.emergency;
      case PriorityLevel.urgent:
        return AppColors.urgent;
      case PriorityLevel.normal:
        return AppColors.normal;
    }
  }

  String _getPriorityLabel() {
    switch (appointment.priority) {
      case PriorityLevel.emergency:
        return 'EMERGENCY';
      case PriorityLevel.urgent:
        return 'URGENT';
      case PriorityLevel.normal:
        return 'NORMAL';
    }
  }

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('MMM dd, yyyy');

    return Container(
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
      child: Column(
        children: [
          // Priority Banner
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.sm,
            ),
            decoration: BoxDecoration(
              color: _getPriorityColor(),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(AppBorderRadius.lg),
                topRight: Radius.circular(AppBorderRadius.lg),
              ),
            ),
            child: Row(
              children: [
                FaIcon(
                  appointment.priority == PriorityLevel.emergency
                      ? FontAwesomeIcons.triangleExclamation
                      : FontAwesomeIcons.clock,
                  color: AppColors.textWhite,
                  size: 14,
                ),
                const SizedBox(width: AppSpacing.sm),
                Text(
                  _getPriorityLabel(),
                  style: AppTextStyles.label.copyWith(
                    color: AppColors.textWhite,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                Text(
                  'Token #${appointment.tokenNumber}',
                  style: AppTextStyles.label.copyWith(
                    color: AppColors.textWhite,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              children: [
                Row(
                  children: [
                    // Doctor Avatar
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(AppBorderRadius.md),
                        gradient: AppColors.primaryGradient,
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(AppBorderRadius.md),
                        child: Image.network(
                          appointment.doctor.imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return const Center(
                              child: FaIcon(
                                FontAwesomeIcons.userDoctor,
                                color: AppColors.textWhite,
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),

                    // Doctor Info
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            appointment.doctor.name,
                            style: AppTextStyles.h4,
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            appointment.doctor.specialization,
                            style: AppTextStyles.bodySmall,
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Row(
                            children: [
                              const FaIcon(
                                FontAwesomeIcons.solidStar,
                                color: AppColors.warning,
                                size: 12,
                              ),
                              const SizedBox(width: AppSpacing.xs),
                              Text(
                                appointment.doctor.rating.toString(),
                                style: AppTextStyles.bodySmall.copyWith(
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

                const SizedBox(height: AppSpacing.md),

                // Appointment Details
                Container(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    borderRadius: BorderRadius.circular(AppBorderRadius.md),
                  ),
                  child: Column(
                    children: [
                      _buildInfoRow(
                        FontAwesomeIcons.calendar,
                        'Date',
                        dateFormat.format(appointment.scheduledDate),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      _buildInfoRow(
                        FontAwesomeIcons.clock,
                        'Time',
                        appointment.scheduledTime,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      _buildInfoRow(
                        FontAwesomeIcons.users,
                        'Queue Position',
                        '#${appointment.queuePosition}',
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      _buildInfoRow(
                        FontAwesomeIcons.hourglass,
                        'Estimated Wait',
                        '~${appointment.estimatedWaitTime} mins',
                      ),
                    ],
                  ),
                ),

                if (appointment.isNoShowPredicted) ...[
                  const SizedBox(height: AppSpacing.md),
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.sm),
                    decoration: BoxDecoration(
                      color: AppColors.warning.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(AppBorderRadius.sm),
                      border: Border.all(
                        color: AppColors.warning.withOpacity(0.3),
                      ),
                    ),
                    child: Row(
                      children: [
                        const FaIcon(
                          FontAwesomeIcons.triangleExclamation,
                          color: AppColors.warning,
                          size: 14,
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: Text(
                            'Please confirm attendance to avoid cancellation',
                            style: AppTextStyles.bodySmall.copyWith(
                              color: AppColors.warning,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        FaIcon(icon, size: 14, color: AppColors.primary),
        const SizedBox(width: AppSpacing.sm),
        Text(label, style: AppTextStyles.bodySmall),
        const Spacer(),
        Text(
          value,
          style: AppTextStyles.bodySmall.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}
