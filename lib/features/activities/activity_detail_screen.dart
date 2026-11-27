import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme.dart';
import '../../core/widgets.dart';

class ActivityDetailScreen extends StatelessWidget {
  const ActivityDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: ListView(padding: EdgeInsets.zero, children: [
            Container(
              height: 240,
              color: const Color(0xFF2E8B5C),
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Column(children: [
                    Row(children: [
                      IconButton(
                          icon: const Icon(Icons.arrow_back),
                          style: IconButton.styleFrom(
                              backgroundColor: Colors.white),
                          onPressed: () => context.pop()),
                      const SizedBox(width: 8),
                      const Pill('Flagship Cleanup'),
                      const Spacer(),
                      const Icon(Icons.share_outlined, color: Colors.white),
                      const SizedBox(width: 12),
                      const Icon(Icons.bookmark_border, color: Colors.white),
                    ]),
                    const Spacer(),
                    const Row(children: [
                      Pill('Sat, Oct 26 • 08:00 AM - 12:30 PM EAT',
                          bg: Colors.white, fg: AppColors.text),
                    ]),
                  ]),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Makerere & Bwaise Community Canal Cleanup',
                        style: TextStyle(
                            fontSize: 26, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 14),
                    AppCard(
                      child: const Row(children: [
                        CircleAvatar(
                            backgroundColor: AppColors.primary,
                            child: Icon(Icons.groups, color: Colors.white)),
                        SizedBox(width: 12),
                        Expanded(
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('DutchBoy Youth Network & KCCA',
                                    style: TextStyle(
                                        fontWeight: FontWeight.w700)),
                                Text('Civic Environmental Partner • 24 Past Events',
                                    style: TextStyle(
                                        fontSize: 12, color: AppColors.muted)),
                              ]),
                        ),
                      ]),
                    ),
                    AppCard(
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Row(children: [
                              Icon(Icons.groups_outlined),
                              SizedBox(width: 8),
                              Expanded(
                                  child: Text('Volunteers Joined',
                                      style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600))),
                              Pill('42 / 60 Registered'),
                            ]),
                            const SizedBox(height: 12),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: const LinearProgressIndicator(
                                  value: 0.7,
                                  minHeight: 8,
                                  color: AppColors.primary,
                                  backgroundColor: Color(0xFFE6EEE8)),
                            ),
                            const SizedBox(height: 8),
                            const Align(
                              alignment: Alignment.centerRight,
                              child: Text('18 Spots Remaining',
                                  style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFF7A5200))),
                            ),
                          ]),
                    ),
                    AppCard(
                      padding: EdgeInsets.zero,
                      child: Column(children: [
                        Container(
                          height: 110,
                          decoration: const BoxDecoration(
                              color: Color(0xFFDDE7DF),
                              borderRadius: BorderRadius.vertical(
                                  top: Radius.circular(16))),
                          child: const Center(
                              child: Icon(Icons.location_on,
                                  size: 40, color: AppColors.primary)),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Row(children: [
                            const Expanded(
                              child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('Bwaise Canal Bridge',
                                        style: TextStyle(
                                            fontSize: 17,
                                            fontWeight: FontWeight.w800)),
                                    Text('Kawempe Division, Kampala, Uganda'),
                                    SizedBox(height: 4),
                                    Text(
                                        'Assembly Point: Next to Kawempe Youth Center Gate',
                                        style: TextStyle(
                                            fontSize: 12,
                                            color: AppColors.muted)),
                                  ]),
                            ),
                            FilledButton.icon(
                              onPressed: () {},
                              icon: const Icon(Icons.directions, size: 18),
                              label: const Text('Directions'),
                              style: FilledButton.styleFrom(
                                  minimumSize: const Size(0, 40),
                                  backgroundColor: AppColors.mintSoft,
                                  foregroundColor: AppColors.primary),
                            ),
                          ]),
                        ),
                      ]),
                    ),
                    sectionTitle('What DutchBoy Provides'),
                    const Wrap(spacing: 8, runSpacing: 8, children: [
                      Pill('Gloves & Boots', bg: Colors.white),
                      Pill('Heavy Rakes', bg: Colors.white),
                      Pill('Trash Sacks', bg: Colors.white),
                      Pill('Drinking Water & First Aid', bg: Colors.white),
                    ]),
                    sectionTitle('What to Bring'),
                    AppCard(
                      child: const Column(children: [
                        _Check('Old gumboots or sturdy sneakers', true),
                        _Check('Sun hat or baseball cap', true),
                        _Check('Reusable water bottle', false),
                      ]),
                    ),
                    AppCard(
                      color: const Color(0xFFE6F3E8),
                      child: const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(children: [
                              Icon(Icons.shield_outlined,
                                  color: AppColors.primary),
                              SizedBox(width: 8),
                              Text('Safety & Protocol Brief',
                                  style: TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.w800)),
                            ]),
                            SizedBox(height: 8),
                            Text(
                                'Tetanus booster verified handlers lead canal wading teams. Heavy protective boots and puncture-resistant nitrile gloves are mandatory inside the drainage perimeter. Paramedics on site throughout the session.',
                                style: TextStyle(fontSize: 13, height: 1.5)),
                          ]),
                    ),
                  ]),
            ),
          ]),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: FilledButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Registered for activity!')));
              context.pop();
            },
            child: const Text('Register for Activity  •  Free'),
          ),
        ),
      ),
    );
  }
}

class _Check extends StatelessWidget {
  final String text;
  final bool checked;
  const _Check(this.text, this.checked);
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(children: [
          Icon(checked ? Icons.check_box : Icons.check_box_outline_blank,
              color: checked ? AppColors.primary : AppColors.muted),
          const SizedBox(width: 12),
          Text(text),
        ]),
      );
}