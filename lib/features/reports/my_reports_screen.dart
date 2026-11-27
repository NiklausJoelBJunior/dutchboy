import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme.dart';
import '../../core/widgets.dart';

class MyReportsScreen extends StatelessWidget {
  const MyReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenBody(children: [
      Row(children: [
        IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.go('/profile')),
        const Text('My Reports',
            style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w800,
                color: AppColors.primary)),
        const Spacer(),
        const Icon(Icons.search),
        const SizedBox(width: 12),
        const Icon(Icons.tune),
      ]),
      const SizedBox(height: 8),
      SizedBox(
        height: 40,
        child: ListView(scrollDirection: Axis.horizontal, children: const [
          Chip(
              label: Text('All  12', style: TextStyle(color: Colors.white)),
              backgroundColor: AppColors.primary),
          SizedBox(width: 8),
          Chip(label: Text('Under Review  2'), backgroundColor: Colors.white),
          SizedBox(width: 8),
          Chip(label: Text('In Progress  2'), backgroundColor: Colors.white),
        ]),
      ),
      const SizedBox(height: 12),
      AppCard(
        color: const Color(0xFFE6F3E8),
        child: const Row(children: [
          Icon(Icons.park_outlined, color: AppColors.primary, size: 32),
          SizedBox(width: 12),
          Expanded(
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Kampala Civic Impact',
                      style: TextStyle(
                          fontWeight: FontWeight.w800,
                          color: AppColors.primary)),
                  Text('83% of your flagged sites were safely cleaned or secured.'),
                ]),
          ),
        ]),
      ),
      FilledButton.icon(
        onPressed: () => context.push('/report/new'),
        icon: const Icon(Icons.add),
        label: const Text('Report New Issue'),
      ),
      const SizedBox(height: 16),
      _report(statusPill('In Progress'), 'Oct 14, 2024',
          'Blocked Drainage & Plastic Culvert', 'Nakawa Division, Sector 4',
          18, 'Timeline',
          extra: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: const LinearProgressIndicator(
                value: 0.65,
                minHeight: 6,
                color: AppColors.primary,
                backgroundColor: Color(0xFFE6EEE8)),
          )),
      _report(statusPill('Under Review'), 'Oct 12, 2024',
          'Illegal E-Waste Dumping Site', 'Near Old Port Bell Road', 9,
          'Details',
          extra: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
                color: const Color(0xFFEEF3EE),
                borderRadius: BorderRadius.circular(10)),
            child: const Text(
                'Awaiting validation from Division Health Inspector.',
                style: TextStyle(fontSize: 12)),
          )),
      _report(statusPill('Resolved'), 'Sep 28, 2024',
          'Stagnant Water & Plastic Bottles', 'Bwaise Ward 2, Kawempe', 34,
          'Certificate',
          extra: const Text('Action taken by Community Sanitation Taskforce',
              style: TextStyle(fontSize: 12, color: AppColors.muted))),
    ]);
  }

  Widget _report(Widget status, String date, String title, String place,
      int votes, String action,
      {Widget? extra}) {
    return AppCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          status,
          const Spacer(),
          Text(date,
              style: const TextStyle(fontSize: 12, color: AppColors.muted)),
        ]),
        const SizedBox(height: 12),
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const AppThumb(Icons.photo_outlined),
          const SizedBox(width: 12),
          Expanded(
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w800)),
              const SizedBox(height: 4),
              Row(children: [
                const Icon(Icons.location_on_outlined,
                    size: 14, color: AppColors.muted),
                const SizedBox(width: 4),
                Expanded(
                    child: Text(place,
                        style: const TextStyle(
                            fontSize: 12, color: AppColors.muted))),
              ]),
              const SizedBox(height: 8),
              Row(children: [
                const Icon(Icons.thumb_up_outlined,
                    size: 16, color: AppColors.primary),
                const SizedBox(width: 4),
                Text('$votes Upvotes',
                    style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary)),
                const Spacer(),
                Text('$action ›',
                    style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        color: AppColors.primary)),
              ]),
            ]),
          ),
        ]),
        if (extra != null) ...[const SizedBox(height: 12), extra],
      ]),
    );
  }
}