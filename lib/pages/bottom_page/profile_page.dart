import 'package:flutter/material.dart';

import '../login_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
      child: Column(
        children: [
          Container(
            width: 90,
            height: 90,
            decoration: BoxDecoration(
              color: const Color(0xFFDCEBFA),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.black, width: 2),
            ),
            alignment: Alignment.center,
            child: const Text('👩🏻‍💼', style: TextStyle(fontSize: 61)),
          ),
          const SizedBox(height: 8),
          const Text(
            'Menuka Balayar',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 2),
          const Text(
            'menuka@example.com',
            style: TextStyle(fontSize: 10, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 26),
          _ProfileOption(
            icon: Icons.event_note,
            title: 'My Bookings',
            backgroundColor: const Color(0xFFEAF3F3),
          ),
          _ProfileOption(
            icon: Icons.payment,
            title: 'Payment Methods',
            backgroundColor: const Color(0xFFFAF2F1),
          ),
          _ProfileOption(
            icon: Icons.history,
            title: 'Rental History',
            backgroundColor: const Color(0xFFF0F2F2),
          ),
          _ProfileOption(
            icon: Icons.notifications_none,
            title: 'Notifications',
            backgroundColor: const Color(0xFFE8EAF6),
          ),
          _ProfileOption(
            icon: Icons.help_outline,
            title: 'Help & Support',
            backgroundColor: const Color(0xFFEAF6F0),
          ),
          _ProfileOption(
            icon: Icons.settings_outlined,
            title: 'Settings',
            backgroundColor: const Color(0xFFF4F4E9),
          ),
          _ProfileOption(
            icon: Icons.logout,
            title: 'Logout',
            backgroundColor: const Color(0xFFFAF2F1),
            onTap: () {
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const LoginPage()),
                (route) => false,
              );
            },
          ),
        ],
      ),
    );
  }
}

class _ProfileOption extends StatelessWidget {
  const _ProfileOption({
    required this.icon,
    required this.title,
    required this.backgroundColor,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final Color backgroundColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: SizedBox(
            height: 38,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  Icon(icon, size: 14, color: const Color(0xFF303030)),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const Icon(Icons.chevron_right, size: 16),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
