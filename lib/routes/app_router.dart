import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../features/handyman/presentation/splash_screen.dart';
import '../features/handyman/presentation/home.dart';
import '../features/handyman/presentation/add_contact.dart';
import '../features/handyman/presentation/our_services.dart';
import '../features/handyman/presentation/how_work.dart';
import '../features/handyman/presentation/aboutUs.dart';

GoRouter createRouter() => GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(path: '/splash', builder: (c, s) => const SplashScreen()),
    GoRoute(path: '/home', builder: (c, s) => const HomeScreen()),
    GoRoute(path: '/addContact', builder: (c, s) => const AddContactScreen()),
    GoRoute(path: '/ourService', builder: (c, s) => const OurServicesScreen()),
    GoRoute(path: '/howWork', builder: (c, s) => const HowWorkScreen()),
    GoRoute(path: '/about', builder: (c, s) => const AboutUsScreen()),
  ],
);