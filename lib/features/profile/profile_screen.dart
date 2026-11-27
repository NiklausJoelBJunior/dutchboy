import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme.dart';
import '../../core/widgets.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenBody(children: [
      const Row(children: [
        Icon(Icons.eco_outlined, color: AppColors.primary),
        SizedBox(width: 8),
        Text('Profile & Impact',
            style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: AppColors.primary)),
        Spacer(),
        Icon(Icons.share_outlined),
        SizedBox(width: 12),
        Icon(Icons.settings_outlined),
      ]),
      const SizedBox(height: 16),
      AppCard(
        child: Column(children: [
          const Row(children: [
            CircleAvatar(
                radius: 36,
                backgroundColor: AppColors.mint,
                child: Text('AK',
                    style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: AppColors.primary))),
            SizedBox(width: 14),
            Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Alex Kigozi',
                        style: TextStyle(
                            fontSize: 22, fontWeight: FontWeight.w800)),
                    Text('Student at Makerere University',
                        style: TextStyle(color: AppColors.muted)),
                    Text('Kampala, Uganda',
                        style: TextStyle(color: AppColors.muted)),
                  ]),
            ),
          ]),
          const SizedBox(height: 14),
          Row(children: [
            const Pill('Eco-Champion Level 3', icon: Icons.spa_outlined),
            const Spacer(),
            OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.edit_outlined, size: 16),
              label: const Text('Edit Profile'),
              style: OutlinedButton.styleFrom(minimumSize: const Size(0, 40)),
            ),
          ]),
        ]),
      ),
      sectionTitle('My Environmental Impact'),
      Row(children: [
        _tile('12', 'Reports Filed', Icons.description_outlined),
        _tile('8', 'Issues Resolved', Icons.check_circle_outline),
      ]),
      Row(children: [
        _tile('5', 'Cleanups Attended', Icons.groups_outlined),
        _tile('45 kg', 'Waste Diverted', Icons.recycling),
      ]),
      sectionTitle('Community Badges & Honors'),
      SizedBox(
        height: 110,
        child: ListView(scrollDirection: Axis.horizontal, children: [
          _badge('First Responder', 'Gold Tier', Icons.bolt,
              const Color(0xFFFFE2A0)),
          _badge('Canal Guardian', 'Water Hero', Icons.water_drop_outlined,
              AppColors.mint),
          _badge('Tree Planter', 'Green Oak', Icons.park_outlined,
              const Color(0xFFE6EEE8)),
        ]),
      ),
      sectionTitle('My Activity & Records'),
      AppCard(
        padding: EdgeInsets.zero,
        child: Column(children: [
          _row(Icons.error_outline, 'My Submitted Reports', '12',
              () => context.go('/reports')),
          _row(Icons.event_available_outlined, 'My Registered Events', '3',
              () => context.go('/activities')),
          _row(Icons.bookmark_border, 'Saved Guides & Bookmarks', '6', () {}),
          ListTile(
            leading: const Icon(Icons.notifications_active_outlined,
                color: AppColors.primary),
            title: const Text('Notification Preferences'),
            trailing: Switch(value: true, onChanged: (_) {}),
          ),
        ]),
      ),
      sectionTitle('Account & Support'),
      AppCard(
        padding: EdgeInsets.zero,
        child: Column(children: [
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('About DutchBoy Uganda'),
            subtitle: const Text('Partner Authorities (KCCA, NEMA)'),
            trailing: const Icon(Icons.open_in_new, size: 18),
          ),
          const ListTile(
            leading: Icon(Icons.privacy_tip_outlined),
            title: Text('Privacy Policy & Terms'),
            trailing: Icon(Icons.chevron_right),
          ),
        ]),
      ),
      OutlinedButton.icon(
        onPressed: () => context.go('/login'),
        icon: const Icon(Icons.logout),
        label: const Text('Log Out'),
        style: OutlinedButton.styleFrom(
            foregroundColor: const Color(0xFFB3261E),
            side: const BorderSide(color: Color(0xFFE9B4B0))),
      ),
    ]);
  }

  Widget _tile(String v, String l, IconData i) => Expanded(
        child: Container(
          margin: const EdgeInsets.all(4),
          padding: const EdgeInsets.all(16),
          decoration: cardBox(),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(i, color: AppColors.primary),
            const SizedBox(height: 10),
            Text(v,
                style: const TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w800,
                    color: AppColors.primary)),
            Text(l, style: const TextStyle(color: AppColors.muted)),
          ]),
        ),
      );

  Widget _badge(String t, String s, IconData i, Color c) => Container(
        width: 120,
        margin: const EdgeInsets.only(right: 10),
        padding: const EdgeInsets.all(10),
        decoration: cardBox(),
        child: Column(children: [
          CircleAvatar(
              backgroundColor: c,
              child: Icon(i, color: AppColors.primary)),
          const SizedBox(height: 6),
          Text(t,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
          Text(s,
              style: const TextStyle(fontSize: 11, color: AppColors.primary)),
        ]),
      );

  Widget _row(IconData i, String t, String count, VoidCallback onTap) =>
      ListTile(
        onTap: onTap,
        leading: Icon(i, color: AppColors.primary),
        title: Text(t),
        trailing: Row(mainAxisSize: MainAxisSize.min, children: [
          Pill(count, bg: const Color(0xFFE6EEE8)),
          const Icon(Icons.chevron_right),
        ]),
      );
}