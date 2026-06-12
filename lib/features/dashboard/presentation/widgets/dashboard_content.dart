import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/widgets/stats_card.dart';
import '../../../../shared/widgets/quick_action_card.dart';
import '../../../../shared/widgets/session_card.dart';
import '../../../../shared/widgets/day_selector.dart';
import 'profile_header.dart';
import 'sidebar_panels.dart';

class DashboardContent extends StatelessWidget {
  const DashboardContent({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 1000;

        final mainContent = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const ProfileHeader(),
            const SizedBox(height: 16),
            _buildStatsGrid(context, constraints.maxWidth),
            const SizedBox(height: 24),
            _buildQuickActions(context),
            const SizedBox(height: 24),
            _buildScheduleSection(context),
            if (!isWide) const SidebarPanels(),
          ],
        );

        if (isWide) {
          return SingleChildScrollView(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: mainContent),
                const SizedBox(width: 320, child: SidebarPanels()),
              ],
            ),
          );
        }

        return SingleChildScrollView(child: mainContent);
      },
    );
  }

  Widget _buildStatsGrid(BuildContext context, double maxWidth) {
    int crossAxisCount = 2;
    if (maxWidth >= 1200) {
      crossAxisCount = 4;
    } else if (maxWidth >= 600) {
      crossAxisCount = 3;
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: GridView.count(
        crossAxisCount: crossAxisCount,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 1.1,
        children: [
          StatsCard(
            title: 'Today\'s Classes',
            value: '4',
            description: 'Scheduled for today',
            icon: Icons.calendar_today,
            accentColor: AppTheme.primaryBlue,
            onTap: () {},
          ),
          StatsCard(
            title: 'Active Classes',
            value: '6',
            description: 'This semester',
            icon: Icons.class_,
            accentColor: AppTheme.accentGreen,
            onTap: () {},
          ),
          StatsCard(
            title: 'Total Students',
            value: '142',
            description: 'Across all groups',
            icon: Icons.people,
            accentColor: AppTheme.accentPurple,
            onTap: () {},
          ),
          StatsCard(
            title: 'Assessments',
            value: '7',
            description: 'Active and waiting',
            icon: Icons.assignment,
            accentColor: AppTheme.accentOrange,
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Text(
            'Quick Actions',
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 140,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            children: [
              QuickActionCard(
                title: 'My Classrooms',
                subtitle: 'View and manage your subjects',
                icon: Icons.folder,
                iconColor: AppTheme.primaryBlue,
                onTap: () {},
              ),
              const SizedBox(width: 16),
              QuickActionCard(
                title: 'Assessments',
                subtitle: 'Grade student submissions',
                icon: Icons.edit_document,
                iconColor: AppTheme.accentOrange,
                onTap: () {},
              ),
              const SizedBox(width: 16),
              QuickActionCard(
                title: 'Topics',
                subtitle: 'Manage curriculum topics',
                icon: Icons.topic,
                iconColor: AppTheme.accentGreen,
                onTap: () {},
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildScheduleSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Text(
            'Daily Schedule',
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
        const SizedBox(height: 16),
        DaySelector(
          initialDate: DateTime.now(),
          onDaySelected: (date) {},
        ),
        const SizedBox(height: 16),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            children: [
              SessionCard(
                sessionNumber: 1,
                timeRange: '07:00–08:30',
                room: 'G-210',
                groupCount: 1,
                subjectName: 'Software Engineering',
                groups: const ['Com2MS5'],
                isMorning: true,
              ),
              SessionCard(
                sessionNumber: 2,
                timeRange: '08:35–10:05',
                room: 'G-211',
                groupCount: 2,
                subjectName: 'Introduction to Artificial Intelligence (AI)',
                groups: const ['Com2MS5', 'Com2MS6'],
                isMorning: true,
              ),
              SessionCard(
                sessionNumber: 5,
                timeRange: '13:30–15:00',
                room: 'Lab-3',
                groupCount: 1,
                subjectName: 'Mobile App Development',
                groups: const ['Com3AS1'],
                isMorning: false,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
