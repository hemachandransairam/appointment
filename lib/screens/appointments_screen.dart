import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:appoinment/constants/app_theme.dart';
import 'package:appoinment/providers/appointment_provider.dart';
import 'package:appoinment/widgets/upcoming_appointment_card.dart';
import 'package:appoinment/models/appointment.dart';

class AppointmentsScreen extends StatefulWidget {
  const AppointmentsScreen({super.key});

  @override
  State<AppointmentsScreen> createState() => _AppointmentsScreenState();
}

class _AppointmentsScreenState extends State<AppointmentsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'My Appointments',
                    style: AppTextStyles.h2,
                  ).animate().fadeIn().slideX(),
                  const SizedBox(height: AppSpacing.md),
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(AppBorderRadius.md),
                    ),
                    child: TabBar(
                      controller: _tabController,
                      indicator: BoxDecoration(
                        gradient: AppColors.primaryGradient,
                        borderRadius: BorderRadius.circular(AppBorderRadius.md),
                      ),
                      labelColor: AppColors.textWhite,
                      unselectedLabelColor: AppColors.textSecondary,
                      labelStyle: AppTextStyles.label.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                      tabs: const [
                        Tab(text: 'Upcoming'),
                        Tab(text: 'Completed'),
                        Tab(text: 'All'),
                      ],
                    ),
                  ).animate().fadeIn(delay: 100.ms).slideY(),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildAppointmentsList(AppointmentStatus.scheduled),
                  _buildAppointmentsList(AppointmentStatus.completed),
                  _buildAppointmentsList(null),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppointmentsList(AppointmentStatus? status) {
    return Consumer<AppointmentProvider>(
      builder: (context, provider, _) {
        List<Appointment> appointments;

        if (status == null) {
          appointments = provider.appointments;
        } else {
          appointments =
              provider.appointments.where((a) => a.status == status).toList();
        }

        if (appointments.isEmpty) {
          return Center(
            child:
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    FaIcon(
                      FontAwesomeIcons.calendarXmark,
                      size: 64,
                      color: AppColors.textSecondary.withOpacity(0.5),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      'No appointments found',
                      style: AppTextStyles.h4.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ).animate().fadeIn().scale(),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          itemCount: appointments.length,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.md),
              child:
                  UpcomingAppointmentCard(
                    appointment: appointments[index],
                  ).animate().fadeIn(delay: (index * 100).ms).slideX(),
            );
          },
        );
      },
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
}
