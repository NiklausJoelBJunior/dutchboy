import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme.dart';
import '../../core/widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenBody(children: [
      Row(children: [
        const Text('DutchBoy',
            style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: AppColors.primary)),
        const Spacer(),
        const Badge(label: Text('2'), child: Icon(Icons.notifications_none)),
        const SizedBox(width: 16),
        const CircleAvatar(
            backgroundColor: AppColors.mint,
            child: Icon(Icons.person_outline, color: AppColors.primary)),
      ]),
      const SizedBox(height: 16),
      const Text('Hello, Alex! 👋',
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800)),
      const SizedBox(height: 4),
      const Row(children: [
        Icon(Icons.location_on_outlined, size: 16, color: AppColors.primary),
        SizedBox(width: 4),
        Text('Makerere, Kampala • Air Quality: Moderate',
            style: TextStyle(color: AppColors.muted, fontSize: 13)),
      ]),
      const SizedBox(height: 16),
      Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
            color: AppColors.primary, borderRadius: BorderRadius.circular(20)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Pill('Grassroots Uganda',
              bg: Color(0xFF0F4A31), fg: Colors.white),
          const SizedBox(height: 12),
          const Text("Let's Make Our Environment Better",
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          const Text(
              'Notice waste accumulation, polluted streams, or blocked gutters? Report in seconds.',
              style: TextStyle(color: Color(0xFFD3F8D6), height: 1.4)),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: () => context.push('/report/new'),
            icon: const Icon(Icons.photo_camera_outlined),
            label: const Text('Report an Issue'),
            style: FilledButton.styleFrom(
                backgroundColor: AppColors.amber,
                foregroundColor: AppColors.text,
                minimumSize: const Size(0, 48)),
          ),
        ]),
      ),
      const SizedBox(height: 12),
      Row(children: [
        _stat('12', 'Reports\nSubmitted', Icons.fact_check_outlined),
        _stat('8', 'Issues\nResolved', Icons.check_circle_outline),
        _stat('45 kg', 'Waste\nDiverted', Icons.delete_outline),
      ]),
      sectionTitle('Recent Community Reports',
          action: 'View all', onTap: () => context.go('/reports')),
      SizedBox(
        height: 150,
        child: ListView(scrollDirection: Axis.horizontal, children: [
          _recent('Under Review', 'Blocked Drainage Canal', 'Nakawa Division',
              '4 community votes', '2h ago'),
          _recent('In Progress', 'Plastic Dump Site', 'Ntinda Shops',
              '11 community votes', '5h ago'),
        ]),
      ),
      const SizedBox(height: 12),
      AppCard(
        color: const Color(0xFFE6F3E8),
        child: Row(children: [
          const CircleAvatar(
              backgroundColor: AppColors.mint,
              child: Icon(Icons.eco_outlined, color: AppColors.primary)),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Eco-Tip of the Day',
                      style: TextStyle(
                          fontWeight: FontWeight.w800,
                          color: AppColors.primary)),
                  SizedBox(height: 4),
                  Text(
                      'Carry a reusable canvas bag when shopping at Owino Market or local kiosks to cut down on polythene kaveera bags.',
                      style: TextStyle(height: 1.4)),
                ]),
          ),
        ]),
      ),
      AppCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: const [
            Pill('Upcoming Drive', bg: Color(0xFFE6EEE8)),
            Spacer(),
            Icon(Icons.calendar_today_outlined,
                size: 14, color: AppColors.muted),
            SizedBox(width: 4),
            Text('This Saturday',
                style: TextStyle(fontSize: 12, color: AppColors.muted)),
          ]),
          const SizedBox(height: 10),
          const Text('Makerere Hill Tree Planting Drive',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
          const SizedBox(height: 6),
          const Text('9:00 AM EAT  •  34 joined',
              style: TextStyle(color: AppColors.muted)),
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerRight,
            child: FilledButton(
              onPressed: () => context.go('/activities'),
              style: FilledButton.styleFrom(
                  minimumSize: const Size(110, 44),
                  backgroundColor: const Color(0xFF0F4A31)),
              child: const Text('Join Now'),
            ),
          ),
        ]),
      ),
      AppCard(
        child: Row(children: [
          const Expanded(
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Explore & Learn',
                      style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primary)),
                  SizedBox(height: 4),
                  Text('Proper Waste Sorting & E-waste Guide for Kampala',
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
                  SizedBox(height: 4),
                  Text('4 min read  •  KCCA Certified',
                      style: TextStyle(fontSize: 12, color: AppColors.muted)),
                ]),
          ),
          const SizedBox(width: 12),
          const AppThumb(Icons.recycling, size: 72),
        ]),
      ),
    ]);
  }

  Widget _stat(String v, String l, IconData i) => Expanded(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: cardBox(),
          child: Column(children: [
            Icon(i, color: AppColors.primary),
            const SizedBox(height: 6),
            Text(v,
                style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: AppColors.primary)),
            Text(l,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 11, color: AppColors.muted)),
          ]),
        ),
      );

  Widget _recent(String status, String title, String place, String votes,
          String time) =>
      Container(
        width: 250,
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.all(14),
        decoration: cardBox(),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            statusPill(status),
            const Spacer(),
            Text(time,
                style: const TextStyle(fontSize: 12, color: AppColors.muted)),
          ]),
          const SizedBox(height: 10),
          Text(title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
          const SizedBox(height: 4),
          Row(children: [
            const Icon(Icons.location_on_outlined,
                size: 14, color: AppColors.muted),
            const SizedBox(width: 4),
            Text(place, style: const TextStyle(color: AppColors.muted)),
          ]),
          const Spacer(),
          const Divider(height: 16),
          Row(children: [
            Text(votes,
                style: const TextStyle(fontSize: 12, color: AppColors.muted)),
            const Spacer(),
            const Icon(Icons.thumb_up_outlined,
                size: 18, color: AppColors.muted),
          ]),
        ]),
      );
}