import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme.dart';
import '../../core/widgets.dart';

class ActivitiesScreen extends StatefulWidget {
  const ActivitiesScreen({super.key});
  @override
  State<ActivitiesScreen> createState() => _ActivitiesScreenState();
}

class _ActivitiesScreenState extends State<ActivitiesScreen> {
  int _tab = 0;
  int _cat = 0;
  static const _cats = ['Cleanups', 'Tree Planting', 'School Workshops'];

  @override
  Widget build(BuildContext context) {
    return ScreenBody(children: [
      const Text('TAKE ACTION TOGETHER',
          style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: AppColors.primary)),
      const SizedBox(height: 2),
      const Text('Activities & Cleanups',
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800)),
      const SizedBox(height: 14),
      SizedBox(
        width: double.infinity,
        child: SegmentedButton<int>(
          showSelectedIcon: false,
          segments: const [
            ButtonSegment(value: 0, label: Text('Upcoming (4)')),
            ButtonSegment(value: 1, label: Text('Joined (2)')),
            ButtonSegment(value: 2, label: Text('Past (8)')),
          ],
          selected: {_tab},
          onSelectionChanged: (s) => setState(() => _tab = s.first),
        ),
      ),
      const SizedBox(height: 12),
      SizedBox(
        height: 40,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: _cats.length,
          separatorBuilder: (_, __) => const SizedBox(width: 8),
          itemBuilder: (_, i) => ChoiceChip(
            label: Text(_cats[i]),
            selected: _cat == i,
            selectedColor: AppColors.primary,
            labelStyle:
                TextStyle(color: _cat == i ? Colors.white : AppColors.text),
            checkmarkColor: Colors.white,
            onSelected: (_) => setState(() => _cat = i),
          ),
        ),
      ),
      const SizedBox(height: 12),
      AppCard(
        padding: EdgeInsets.zero,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(
            height: 150,
            decoration: const BoxDecoration(
              color: Color(0xFF2E8B5C),
              borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
            ),
            padding: const EdgeInsets.all(12),
            child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Pill('SAT, OCT 26 • 08:00 AM',
                      bg: Colors.white, fg: AppColors.text),
                  Spacer(),
                  Pill('DutchBoy Flagship'),
                ]),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Makerere & Bwaise Community Canal Cleanup',
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 6),
                  const Row(children: [
                    Icon(Icons.location_on_outlined,
                        size: 16, color: AppColors.primary),
                    SizedBox(width: 4),
                    Text('Bwaise Canal Bridge, Kampala',
                        style: TextStyle(color: AppColors.muted)),
                  ]),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                        color: const Color(0xFFE6F3E8),
                        borderRadius: BorderRadius.circular(12)),
                    child: const Text(
                        'Tools & gloves provided: DutchBoy safety kits, rake gear, biodegradable sacks, and drinking water stationed on site.',
                        style: TextStyle(fontSize: 13, height: 1.4)),
                  ),
                  const SizedBox(height: 12),
                  const Text('42 volunteers joined',
                      style: TextStyle(color: AppColors.muted)),
                  const SizedBox(height: 12),
                  FilledButton.icon(
                    onPressed: () => context.push('/activity'),
                    icon: const Icon(Icons.person_add_alt_1_outlined),
                    label: const Text('Join Activity'),
                  ),
                ]),
          ),
        ]),
      ),
      sectionTitle('Upcoming Schedule', action: 'Kampala Region'),
      _event('NOV', '02', 'Reforestation', 'Urban Tree Planting Day',
          'Makerere University Campus', '28 volunteers', context),
      _event('NOV', '09', 'Recycling Drive', 'E-Waste Drop-off & Awareness',
          'Nakawa Innovation Hub', '15 volunteers', context),
      _event('NOV', '16', 'Conservation Walk', 'Wetland Preservation Walk',
          'Entebbe Botanical Gardens', '50 volunteers', context,
          joined: true),
      Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
            color: const Color(0xFF176B48),
            borderRadius: BorderRadius.circular(16)),
        child: Row(children: [
          const Expanded(
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('GRASSROOTS LEADERS',
                      style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFFD3F8D6))),
                  SizedBox(height: 4),
                  Text('Organize in your Zone',
                      style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                          color: Colors.white)),
                  SizedBox(height: 4),
                  Text('Lead a localized cleanup or tree nursery initiative.',
                      style: TextStyle(fontSize: 12, color: Colors.white70)),
                ]),
          ),
          FilledButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.add_circle_outline, size: 18),
            label: const Text('Propose'),
            style: FilledButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: AppColors.primary,
                minimumSize: const Size(0, 44)),
          ),
        ]),
      ),
    ]);
  }

  Widget _event(String m, String d, String tag, String title, String place,
      String vols, BuildContext context,
      {bool joined = false}) {
    return AppCard(
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(
          width: 56,
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
              color: const Color(0xFFE6EEE8),
              borderRadius: BorderRadius.circular(12)),
          child: Column(children: [
            Text(m,
                style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary)),
            Text(d,
                style:
                    const TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
            const Text('2024',
                style: TextStyle(fontSize: 10, color: AppColors.muted)),
          ]),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Pill(tag),
            const SizedBox(height: 6),
            Text(title,
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
            const SizedBox(height: 2),
            Text(place,
                style: const TextStyle(fontSize: 13, color: AppColors.muted)),
            const SizedBox(height: 8),
            Row(children: [
              Expanded(
                  child: Text(vols,
                      style: const TextStyle(
                          fontSize: 13, fontWeight: FontWeight.w600))),
              FilledButton(
                onPressed: () => context.push('/activity'),
                style: FilledButton.styleFrom(
                    minimumSize: const Size(90, 40),
                    backgroundColor: joined ? AppColors.mint : null,
                    foregroundColor: joined ? AppColors.primary : null),
                child: Text(joined ? 'View Pass' : 'Join'),
              ),
            ]),
          ]),
        ),
      ]),
    );
  }
}