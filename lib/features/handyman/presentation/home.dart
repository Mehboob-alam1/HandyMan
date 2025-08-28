import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:handyman_app/features/handyman/widgets/circular_image_with_text.dart';
import '../../../theme/app_theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Widget tile(BuildContext context, {required IconData icon, required String title, VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFE9E9E9),
          borderRadius: BorderRadius.circular(20),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            const SizedBox(width: 8),
             IconPill(icon: icon),
            const SizedBox(width: 16),
            Expanded(child: Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600))),
            const SizedBox(width: 12),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFDADADA),

      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          children: [
            const SizedBox(height: 12),
            Image.asset(
              'assets/logo.png',
              width: 80,   // set width
              height: 80,  // set height
              fit: BoxFit.contain, // keeps aspect ratio inside the box
            ),
            const SizedBox(height: 16),
            BorderedImageWithText(
              image: const AssetImage('assets/home_renew.png'),
              text: 'Home Reno Services\ncomfort and values',
              size: 160,
              borderColor: Colors.white,
              borderRadius: 28, // makes it softer, not a tight circle
            ),
            const SizedBox(height: 16),
            tile(context, icon: Icons.work_history_rounded, title: 'Work order form', onTap: () => context.push('/addContact')),
            const SizedBox(height: 16),
            tile(context, icon: Icons.room_service_sharp, title: 'Our major service', onTap: () => context.push('/ourService')),
            const SizedBox(height: 16),
            tile(context, icon: Icons.description_outlined, title: 'How its work', onTap: () => context.push('/howWork')),
            const SizedBox(height: 16),
            tile(context, icon: Icons.info_outline_rounded, title: 'About Us', onTap: () => context.push('/about')),
            const SizedBox(height: 24),
            Center(child: Container(width: 80, height: 6, decoration: BoxDecoration(color: const Color(0xFF6C677A), borderRadius: BorderRadius.circular(12)))),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: const [
                _CircleIcon(icon: FontAwesomeIcons.youtube),
                _CircleIcon(icon: FontAwesomeIcons.instagram),
                _CircleIcon(icon: FontAwesomeIcons.facebook),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
              decoration: BoxDecoration(
                color: Color(0xFFFBF9FF),
                borderRadius: BorderRadius.circular(28),
              ),
              child: Row(
                children: const [
                  _CircleIcon(icon: Icons.phone),
                  Spacer(),
                  _CircleIcon(icon: Icons.mail_outline),
                  Spacer(),
                  _AvatarPlaceholder(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TopIsland extends StatelessWidget {
  const _TopIsland({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 180, height: 40,
      decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(22)),
    );
  }
}

class _CircleIcon extends StatelessWidget {
  const _CircleIcon({required this.icon});
  final IconData icon;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48, height: 48,
      decoration: BoxDecoration(
        color: const Color(0xFF676479), borderRadius: BorderRadius.circular(28),
      ),
      alignment: Alignment.center,
      child: Icon(icon, color:  Colors.white),
    );
  }
}

class _AvatarPlaceholder extends StatelessWidget {
  const _AvatarPlaceholder();
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48, height: 48,
      decoration: BoxDecoration(
        color: Color(0xFF676479), shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: const Text('DP', style: TextStyle(color: Colors.white)),
    );
  }
}