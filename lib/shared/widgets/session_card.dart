import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import 'badge_chip.dart';

class SessionCard extends StatelessWidget {
  final int sessionNumber;
  final String timeRange;
  final String room;
  final int groupCount;
  final String subjectName;
  final List<String> groups;
  final bool isMorning;

  const SessionCard({
    super.key,
    required this.sessionNumber,
    required this.timeRange,
    required this.room,
    required this.groupCount,
    required this.subjectName,
    required this.groups,
    required this.isMorning,
  });

  @override
  Widget build(BuildContext context) {
    final accentColor = isMorning
        ? AppTheme.primaryBlue
        : AppTheme.accentOrange;

    return Card.outlined(
      margin: const EdgeInsets.only(bottom: 12),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Theme.of(context).dividerColor),
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Left accent bar
            Container(width: 4, color: accentColor),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Session Badge
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: accentColor.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'S',
                              style: TextStyle(
                                fontSize: 10,
                                color: accentColor,
                                fontWeight: FontWeight.bold,
                                height: 1,
                              ),
                            ),
                            Text(
                              '$sessionNumber',
                              style: TextStyle(
                                fontSize: 16,
                                color: accentColor,
                                fontWeight: FontWeight.bold,
                                height: 1.1,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    // Session Details
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                timeRange,
                                style: Theme.of(context).textTheme.labelLarge
                                    ?.copyWith(
                                      fontWeight: FontWeight.bold,
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.onSurface,
                                    ),
                              ),
                              Text(
                                '$room • $groupCount groups',
                                style: Theme.of(context).textTheme.labelMedium,
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            subjectName,
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: [
                              ...groups.map(
                                (g) => BadgeChip(
                                  label: g,
                                  backgroundColor: AppTheme.border.withOpacity(
                                    0.5,
                                  ),
                                  textColor: Theme.of(
                                    context,
                                  ).colorScheme.onSurface,
                                  isSmall: true,
                                ),
                              ),
                              BadgeChip(
                                label: isMorning ? 'Morning' : 'Afternoon',
                                backgroundColor: accentColor.withOpacity(0.1),
                                textColor: accentColor,
                                isSmall: true,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
