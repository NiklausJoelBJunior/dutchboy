import 'package:flutter/material.dart';
import '../../core/theme.dart';
import '../../core/widgets.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});
  @override
  Widget build(BuildContext context) => const ScreenBody(children: [
        Text('Explore & Learn',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800)),
        SizedBox(height: 12),
        AppCard(
            child: Text('Waste & eco guides coming soon.',
                style: TextStyle(color: AppColors.muted))),
      ]);
}