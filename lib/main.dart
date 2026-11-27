import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'core/theme.dart';
import 'features/activities/activities_screen.dart';
import 'features/activities/activity_detail_screen.dart';
import 'features/auth/login_screen.dart';
import 'features/explore/explore_screen.dart';
import 'features/home/home_screen.dart';
import 'features/onboarding/welcome_screen.dart';
import 'features/profile/profile_screen.dart';
import 'features/reports/my_reports_screen.dart';
import 'features/reports/report_issue_screen.dart';
import 'features/shell/app_shell.dart';

void main() => runApp(const DutchBoyApp());

final _router = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (_, __) => const WelcomeScreen()),
    GoRoute(path: '/login', builder: (_, __) => const LoginScreen()),
    ShellRoute(
      builder: (_, __, child) => AppShell(child: child),
      routes: [
        GoRoute(path: '/home', builder: (_, __) => const HomeScreen()),
        GoRoute(path: '/explore', builder: (_, __) => const ExploreScreen()),
        GoRoute(
            path: '/activities', builder: (_, __) => const ActivitiesScreen()),
        GoRoute(path: '/reports', builder: (_, __) => const MyReportsScreen()),
        GoRoute(path: '/profile', builder: (_, __) => const ProfileScreen()),
      ],
    ),
    GoRoute(
        path: '/activity', builder: (_, __) => const ActivityDetailScreen()),
    GoRoute(
        path: '/report/new', builder: (_, __) => const ReportIssueScreen()),
  ],
);

class DutchBoyApp extends StatelessWidget {
  const DutchBoyApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp.router(
        title: 'DutchBoy',
        debugShowCheckedModeBanner: false,
        theme: buildTheme(),
        routerConfig: _router,
      );
}