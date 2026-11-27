import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Text('DutchBoy',
                          style: TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.w800,
                              color: AppColors.primary)),
                      SizedBox(width: 6),
                      Icon(Icons.eco_outlined, color: AppColors.primary),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppColors.mintSoft,
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: AppColors.mint),
                    ),
                    child: const Text('Small Actions. Greener Future.',
                        style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: AppColors.primary)),
                  ),
                  const SizedBox(height: 20),
                  // Hero banner (replace with a real image later)
                  Container(
                    height: 190,
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    alignment: Alignment.bottomLeft,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      gradient: const LinearGradient(
                        colors: [Color(0xFF2E8B5C), Color(0xFF0F4A31)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('CIVIC INITIATIVE',
                            style: TextStyle(
                                color: AppColors.amber,
                                fontWeight: FontWeight.w700,
                                fontSize: 12)),
                        SizedBox(height: 4),
                        Text('Together for Clean Neighborhoods',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.w700)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text.rich(
                    TextSpan(children: const [
                      TextSpan(text: 'Your Community. '),
                      TextSpan(
                          text: 'A Greener Future.',
                          style: TextStyle(color: AppColors.primary)),
                    ]),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        fontSize: 26, fontWeight: FontWeight.w800, height: 1.2),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Join thousands of Ugandans taking environmental action. '
                    'Report waste and pollution in Kampala, learn sustainable '
                    'habits, and participate in local cleanups.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontSize: 15, height: 1.5, color: AppColors.muted),
                  ),
                  const SizedBox(height: 20),
                  const _FeatureCard(
                    icon: Icons.photo_camera_outlined,
                    title: 'Quick Geotagged Issue Reporting',
                    subtitle: 'Snap photo, pin location, and alert local ward...',
                  ),
                  const _FeatureCard(
                    icon: Icons.menu_book_outlined,
                    title: 'Practical Waste & Eco Guides',
                    subtitle: 'Actionable composting, sorting, and energy...',
                  ),
                  const _FeatureCard(
                    icon: Icons.handshake_outlined,
                    title: 'Community Cleanups & Tree Planting',
                    subtitle: 'Team up with grassroots youth groups across...',
                    amber: true,
                  ),
                  const SizedBox(height: 12),
                  FilledButton(
                    onPressed: () => context.go('/login'),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Get Started / Create Account'),
                        SizedBox(width: 8),
                        Icon(Icons.arrow_forward, size: 20),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton(
                    onPressed: () => context.go('/login'),
                    child: const Text('I Already Have an Account - Log In'),
                  ),
                  const SizedBox(height: 16),
                  const Text('Supported by Uganda Youth Environmental Network',
                      style: TextStyle(fontSize: 12, color: AppColors.muted)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool amber;

  const _FeatureCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.amber = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE0E6E1)),
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: amber ? const Color(0xFFFBF0DA) : const Color(0xFFE6EEE8),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon,
                color: amber ? const Color(0xFF7A5200) : AppColors.primary),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontWeight: FontWeight.w700, fontSize: 15)),
                const SizedBox(height: 2),
                Text(subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        fontSize: 13, color: AppColors.muted)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}