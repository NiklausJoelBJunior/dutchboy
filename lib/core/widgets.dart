import 'package:flutter/material.dart';
import 'theme.dart';

BoxDecoration cardBox([Color c = Colors.white]) => BoxDecoration(
      color: c,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: const Color(0xFFE0E6E1)),
    );

class ScreenBody extends StatelessWidget {
  final List<Widget> children;
  const ScreenBody({super.key, required this.children});
  @override
  Widget build(BuildContext context) => Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
              children: children),
        ),
      );
}

class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  final Color color;
  const AppCard(
      {super.key,
      required this.child,
      this.padding = const EdgeInsets.all(16),
      this.color = Colors.white});
  @override
  Widget build(BuildContext context) => Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: padding,
      decoration: cardBox(color),
      child: child);
}

class Pill extends StatelessWidget {
  final String text;
  final Color bg, fg;
  final IconData? icon;
  const Pill(this.text,
      {super.key,
      this.bg = AppColors.mintSoft,
      this.fg = AppColors.primary,
      this.icon});
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration:
            BoxDecoration(color: bg, borderRadius: BorderRadius.circular(20)),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: fg),
            const SizedBox(width: 4)
          ],
          Text(text,
              style: TextStyle(
                  fontSize: 12, fontWeight: FontWeight.w700, color: fg)),
        ]),
      );
}

Pill statusPill(String s) {
  switch (s) {
    case 'In Progress':
      return Pill(s, bg: AppColors.mint, fg: const Color(0xFF0F4A31));
    case 'Resolved':
      return Pill(s,
          bg: AppColors.primary,
          fg: Colors.white,
          icon: Icons.check_circle_outline);
    default:
      return Pill(s, bg: const Color(0xFFFFE9B8), fg: const Color(0xFF5A4300));
  }
}

Widget sectionTitle(String t, {String? action, VoidCallback? onTap}) =>
    Padding(
      padding: const EdgeInsets.fromLTRB(0, 12, 0, 10),
      child: Row(children: [
        Expanded(
            child: Text(t,
                style:
                    const TextStyle(fontSize: 18, fontWeight: FontWeight.w800))),
        if (action != null)
          TextButton(
              onPressed: onTap,
              child: Text(action,
                  style: const TextStyle(fontWeight: FontWeight.w700))),
      ]),
    );

/// Placeholder for photos until real images are added.
class AppThumb extends StatelessWidget {
  final IconData icon;
  final double size;
  const AppThumb(this.icon, {super.key, this.size = 80});
  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
            color: AppColors.mintSoft, borderRadius: BorderRadius.circular(12)),
        child: Icon(icon, color: AppColors.primary, size: size / 2.5),
      );
}