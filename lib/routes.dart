import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sms_e_park/auth/presentation/pages/login_page.dart';
import 'package:sms_e_park/home/home_page.dart';
import 'package:sms_e_park/home/onboarding_page.dart';
import 'package:sms_e_park/parking/presetation/pages/add_parking_page.dart';
import 'package:sms_e_park/parking/presetation/pages/visitor_parking_report_page.dart';
import 'package:sms_e_park/rules/presentation/rules_page.dart';
import 'package:sms_e_park/user_account/presentation/pages/user_account_page.dart';

enum AppRoute { onboarding, login, addParking, parkingReport, userAccount, rules }

final currentRouteStateProvider = StateProvider<AppRoute?>((ref) {
  return null;
});


final GlobalKey<NavigatorState> _rootNavigator = GlobalKey(debugLabel: 'root');
final GlobalKey<NavigatorState> _shellNavigator =
GlobalKey(debugLabel: 'shell');

final routeProvider = Provider((ref)  {
  return GoRouter(initialLocation: '/',navigatorKey: _rootNavigator, debugLogDiagnostics: true, routes: [
    GoRoute(
        path: '/',
        name: AppRoute.onboarding.name,
        builder: (context, state) => const OnboardingPage()),
    GoRoute(
        path: '/login',
        name: AppRoute.login.name,
        builder: (context, state) => const LoginPage()),
    ShellRoute(
      navigatorKey: _shellNavigator,
        builder: (context, state, child) => HomePage(child: child),
        routes: [
          GoRoute(
              path: '/add-parking',
              name: AppRoute.addParking.name,
              builder: (context, state) => const AddParkingPage()),
          GoRoute(
              path: '/parking-report',
              name: AppRoute.parkingReport.name,
              builder: (context, state) => const VisitorParkingReportPage()),
          GoRoute(
              path: '/user-account',
              name: AppRoute.userAccount.name,
              builder: (context, state) => const UserAccountPage()),
          GoRoute(
              path: '/rules',
              name: AppRoute.rules.name,
              builder: (context, state) => const RulesPage()),
        ]),


  ]);
});
