import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../theme/app_theme.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          children: [
            Row(
              children: [
                IconButton(
                  onPressed: () => context.go('/home'),
                  style: IconButton.styleFrom(backgroundColor: Colors.white, shape: const CircleBorder()),
                  icon: const Icon(Icons.arrow_back_ios_new_rounded),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              width: 130, // outer circle size
              height: 130,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 6,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Center(
                child: Image.asset(
                  'assets/logo.png',
                  width: 80,   // image size inside the circle
                  height: 80,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text('About Us:', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
            const SizedBox(height: 8),
            const Text('At 365 Handyman Services, we take pride in delivering dependable, high-quality handyman solutions tailored to your needs. With years of experience in renovations, repairs, and general maintenance, our skilled and licensed team is equipped to handle projects of any size — from quick fixes to full-scale improvements.\n\nWe are committed to: Exceptional craftsmanship, Timely professional service.\nComplete customer satisfaction. Fully licensed and insured.'),
            const SizedBox(height: 16),
            const Text('Our Vision:', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
            const SizedBox(height: 8),
            const Text('Our vision is to become the most trusted and reliable handyman service, recognized for: Fast responsive service, Superior workmanship, Affordable and transparent pricing. We aim to build long-lasting relationships with our clients by delivering honest, dependable service that enhances the safety, comfort, and value of every home and community we serve.'),
            const SizedBox(height: 24),
            Align(
              alignment: Alignment.centerRight,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: const [
                  Text('Thanks'),
                  Text('365 Handyman Services', style: TextStyle(fontWeight: FontWeight.w700)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}