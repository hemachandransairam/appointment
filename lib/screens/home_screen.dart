import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:appoinment/constants/app_theme.dart';
import 'package:appoinment/providers/appointment_provider.dart';
import 'package:appoinment/screens/doctors_list_screen.dart';
import 'package:appoinment/screens/appointments_screen.dart';
import 'package:appoinment/screens/queue_tracker_screen.dart';
import 'package:appoinment/widgets/gradient_card.dart';
import 'package:appoinment/widgets/stat_card.dart';
import 'package:appoinment/widgets/upcoming_appointment_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const _HomeContent(),
    const DoctorsListScreen(),
    const AppointmentsScreen(),
    const QueueTrackerScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          boxShadow: [
            BoxShadow(
              color: AppColors.shadowMedium,
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.sm,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(0, FontAwesomeIcons.house, 'Home'),
                _buildNavItem(1, FontAwesomeIcons.userDoctor, 'Doctors'),
                _buildNavItem(
                  2,
                  FontAwesomeIcons.calendarCheck,
                  'Appointments',
                ),
                _buildNavItem(3, FontAwesomeIcons.clockRotateLeft, 'Queue'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon, String label) {
    final isSelected = _selectedIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(
          horizontal: isSelected ? AppSpacing.md : AppSpacing.sm,
          vertical: AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          gradient: isSelected ? AppColors.primaryGradient : null,
          borderRadius: BorderRadius.circular(AppBorderRadius.md),
        ),
        child: Row(
          children: [
            FaIcon(
              icon,
              size: 20,
              color: isSelected ? AppColors.textWhite : AppColors.textSecondary,
            ),
            if (isSelected) ...[
              const SizedBox(width: AppSpacing.sm),
              Text(
                label,
                style: AppTextStyles.label.copyWith(
                  color: AppColors.textWhite,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ],
        ),
      ),
    ).animate().fadeIn().scale();
  }
}

class _HomeContent extends StatelessWidget {
  const _HomeContent();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: CustomScrollView(
        slivers: [
          // App Bar
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Hello, Patient 👋',
                            style: AppTextStyles.h3,
                          ).animate().fadeIn().slideX(),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            'How are you feeling today?',
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: AppColors.textSecondary,
                            ),
                          ).animate().fadeIn(delay: 100.ms).slideX(),
                        ],
                      ),
                      Container(
                        decoration: BoxDecoration(
                          gradient: AppColors.primaryGradient,
                          borderRadius: BorderRadius.circular(
                            AppBorderRadius.md,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primary.withOpacity(0.3),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: IconButton(
                          onPressed: () {},
                          icon: const FaIcon(
                            FontAwesomeIcons.bell,
                            color: AppColors.textWhite,
                            size: 20,
                          ),
                        ),
                      ).animate().fadeIn(delay: 200.ms).scale(),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Quick Stats
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              child: Consumer<AppointmentProvider>(
                builder: (context, provider, _) {
                  return Row(
                    children: [
                      Expanded(
                        child:
                            StatCard(
                              icon: FontAwesomeIcons.calendarCheck,
                              label: 'Upcoming',
                              value:
                                  provider.upcomingAppointments.length
                                      .toString(),
                              gradient: AppColors.primaryGradient,
                            ).animate().fadeIn(delay: 300.ms).slideY(),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child:
                            StatCard(
                              icon: FontAwesomeIcons.clockRotateLeft,
                              label: 'Completed',
                              value:
                                  provider.completedAppointments.length
                                      .toString(),
                              gradient: AppColors.successGradient,
                            ).animate().fadeIn(delay: 400.ms).slideY(),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.lg)),

          // Quick Actions
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Quick Actions',
                    style: AppTextStyles.h4,
                  ).animate().fadeIn(delay: 500.ms),
                  const SizedBox(height: AppSpacing.md),
                  Row(
                    children: [
                      Expanded(
                        child:
                            GradientCard(
                              gradient: AppColors.primaryGradient,
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => const DoctorsListScreen(),
                                  ),
                                );
                              },
                              child: Column(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(
                                      AppSpacing.md,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.2),
                                      borderRadius: BorderRadius.circular(
                                        AppBorderRadius.md,
                                      ),
                                    ),
                                    child: const FaIcon(
                                      FontAwesomeIcons.calendarPlus,
                                      color: AppColors.textWhite,
                                      size: 28,
                                    ),
                                  ),
                                  const SizedBox(height: AppSpacing.sm),
                                  const Text(
                                    'Book\nAppointment',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: AppColors.textWhite,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            ).animate().fadeIn(delay: 600.ms).scale(),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child:
                            GradientCard(
                              gradient: AppColors.accentGradient,
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => const QueueTrackerScreen(),
                                  ),
                                );
                              },
                              child: Column(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(
                                      AppSpacing.md,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.2),
                                      borderRadius: BorderRadius.circular(
                                        AppBorderRadius.md,
                                      ),
                                    ),
                                    child: const FaIcon(
                                      FontAwesomeIcons.listCheck,
                                      color: AppColors.textWhite,
                                      size: 28,
                                    ),
                                  ),
                                  const SizedBox(height: AppSpacing.sm),
                                  const Text(
                                    'Track\nQueue',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: AppColors.textWhite,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            ).animate().fadeIn(delay: 700.ms).scale(),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.xl)),

          // Upcoming Appointments
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Upcoming Appointments',
                    style: AppTextStyles.h4,
                  ).animate().fadeIn(delay: 800.ms),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const AppointmentsScreen(),
                        ),
                      );
                    },
                    child: const Text('View All'),
                  ),
                ],
              ),
            ),
          ),

          // Appointments List
          Consumer<AppointmentProvider>(
            builder: (context, provider, _) {
              final upcoming = provider.upcomingAppointments;

              if (upcoming.isEmpty) {
                return SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.xl),
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(AppSpacing.xl),
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            borderRadius: BorderRadius.circular(
                              AppBorderRadius.lg,
                            ),
                          ),
                          child: Column(
                            children: [
                              FaIcon(
                                FontAwesomeIcons.calendarXmark,
                                size: 64,
                                color: AppColors.textSecondary.withOpacity(0.5),
                              ),
                              const SizedBox(height: AppSpacing.md),
                              Text(
                                'No upcoming appointments',
                                style: AppTextStyles.h4.copyWith(
                                  color: AppColors.textSecondary,
                                ),
                              ),
                              const SizedBox(height: AppSpacing.sm),
                              Text(
                                'Book your first appointment now!',
                                style: AppTextStyles.bodyMedium.copyWith(
                                  color: AppColors.textTertiary,
                                ),
                              ),
                            ],
                          ),
                        ).animate().fadeIn().scale(),
                      ],
                    ),
                  ),
                );
              }

              return SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate((context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.md),
                      child:
                          UpcomingAppointmentCard(appointment: upcoming[index])
                              .animate()
                              .fadeIn(delay: (900 + index * 100).ms)
                              .slideX(),
                    );
                  }, childCount: upcoming.length > 3 ? 3 : upcoming.length),
                ),
              );
            },
          ),

          const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.xl)),
        ],
      ),
    );
  }
}
