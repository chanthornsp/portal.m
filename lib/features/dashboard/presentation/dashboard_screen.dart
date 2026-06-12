import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'widgets/dashboard_content.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _currentIndex = 0;
  bool _isVisible = true;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop = constraints.maxWidth >= 800;

        if (isDesktop) {
          return Scaffold(
            body: SafeArea(
              child: Row(
                children: [
                  _buildDesktopNavigationRail(context),
                  Expanded(
                    child: _buildBodyContent(),
                  ),
                ],
              ),
            ),
          );
        }

        return Scaffold(
          extendBody: true,
          body: NotificationListener<UserScrollNotification>(
            onNotification: (notification) {
              if (notification.direction == ScrollDirection.reverse) {
                if (_isVisible) setState(() => _isVisible = false);
              } else if (notification.direction == ScrollDirection.forward) {
                if (!_isVisible) setState(() => _isVisible = true);
              }
              return false;
            },
            child: SafeArea(
              bottom: false,
              child: _buildBodyContent(),
            ),
          ),
          bottomNavigationBar: AnimatedSlide(
            duration: const Duration(milliseconds: 300),
            offset: _isVisible ? Offset.zero : const Offset(0, 2),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.only(left: 24.0, right: 24.0, bottom: 24.0),
                child: Container(
                  height: 64,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surface,
                    borderRadius: BorderRadius.circular(50.0),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildNavItem(Icons.dashboard_outlined, Icons.dashboard, 0, context),
                      _buildNavItem(Icons.calendar_month_outlined, Icons.calendar_month, 1, context),
                      _buildNavItem(Icons.class_outlined, Icons.class_, 2, context),
                      _buildNavItem(Icons.assignment_outlined, Icons.assignment, 3, context),
                      _buildNavItem(Icons.settings_outlined, Icons.settings, 4, context),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildBodyContent() {
    return IndexedStack(
      index: _currentIndex,
      children: [
        const DashboardContent(),
        const Center(child: Text('Schedule Screen')),
        const Center(child: Text('Classroom Screen')),
        const Center(child: Text('Assessment Screen')),
        const Center(child: Text('Settings Screen')),
      ],
    );
  }

  Widget _buildDesktopNavigationRail(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 24.0),
      child: Container(
        width: 64,
        padding: const EdgeInsets.symmetric(vertical: 24.0),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(50.0),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildNavItem(Icons.dashboard_outlined, Icons.dashboard, 0, context),
            const SizedBox(height: 32),
            _buildNavItem(Icons.calendar_month_outlined, Icons.calendar_month, 1, context),
            const SizedBox(height: 32),
            _buildNavItem(Icons.class_outlined, Icons.class_, 2, context),
            const SizedBox(height: 32),
            _buildNavItem(Icons.assignment_outlined, Icons.assignment, 3, context),
            const SizedBox(height: 32),
            _buildNavItem(Icons.settings_outlined, Icons.settings, 4, context),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, IconData selectedIcon, int index, BuildContext context) {
    final isSelected = _currentIndex == index;
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: () {
        setState(() {
          _currentIndex = index;
        });
      },
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected ? theme.colorScheme.secondaryContainer : Colors.transparent,
          shape: BoxShape.circle,
        ),
        child: Icon(
          isSelected ? selectedIcon : icon,
          color: isSelected ? theme.colorScheme.onSecondaryContainer : theme.colorScheme.onSurfaceVariant,
          size: 26,
        ),
      ),
    );
  }
}
