import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme.dart';
import '../../core/widgets.dart';

class ReportIssueScreen extends StatefulWidget {
  const ReportIssueScreen({super.key});
  @override
  State<ReportIssueScreen> createState() => _ReportIssueScreenState();
}

class _ReportIssueScreenState extends State<ReportIssueScreen> {
  int _cat = 0;
  int _urgency = 1;
  bool _confirm = false;
  static const _cats = [
    'Plastic Waste',
    'Blocked Drainage',
    'E-Waste',
    'Water Pollution'
  ];
  static const _urg = ['Low', 'Medium', 'Immediate'];

  Widget _label(String t, {String? hint}) => Padding(
        padding: const EdgeInsets.only(top: 18, bottom: 8),
        child: Row(children: [
          Expanded(
              child: Text(t,
                  style: const TextStyle(
                      fontWeight: FontWeight.w700, fontSize: 15))),
          if (hint != null)
            Text(hint,
                style: const TextStyle(fontSize: 12, color: AppColors.muted)),
        ]),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
            icon: const Icon(Icons.arrow_back), onPressed: () => context.pop()),
        title: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Report an Issue',
                  style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18)),
              Text('DutchBoy Civic Action',
                  style: TextStyle(fontSize: 11, color: AppColors.primary)),
            ]),
        actions: const [Icon(Icons.help_outline), SizedBox(width: 16)],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: ListView(padding: const EdgeInsets.all(16), children: [
            AppCard(
              color: const Color(0xFFE6F3E8),
              child: const Text(
                  'Report environmental violations, dumping, or hazards in your community. Reports are verified and shared with local environmental watch officers in Kampala.',
                  style: TextStyle(fontSize: 13, height: 1.4)),
            ),
            _label('Photo Evidence *', hint: '0 of 3 photos added'),
            InkWell(
              onTap: () {}, // TODO: image_picker
              child: Container(
                height: 130,
                decoration: BoxDecoration(
                  color: const Color(0xFFF4FAF4),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.border, width: 1.5),
                ),
                child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.add_a_photo_outlined,
                          color: AppColors.primary, size: 30),
                      SizedBox(height: 8),
                      Text('Add Photos or Evidence',
                          style: TextStyle(fontWeight: FontWeight.w700)),
                      Text('Take photo or browse',
                          style: TextStyle(
                              fontSize: 12, color: AppColors.muted)),
                    ]),
              ),
            ),
            _label('Category *', hint: 'Select main issue'),
            Wrap(spacing: 8, runSpacing: 8, children: [
              for (var i = 0; i < _cats.length; i++)
                ChoiceChip(
                  label: Text(_cats[i]),
                  selected: _cat == i,
                  selectedColor: AppColors.primary,
                  checkmarkColor: Colors.white,
                  labelStyle: TextStyle(
                      color: _cat == i ? Colors.white : AppColors.text),
                  onSelected: (_) => setState(() => _cat = i),
                ),
            ]),
            _label('Report Title *'),
            const TextField(
                maxLength: 80,
                decoration:
                    InputDecoration(hintText: 'Briefly summarize the issue')),
            _label('Incident Description *'),
            const TextField(
              maxLines: 5,
              maxLength: 300,
              decoration: InputDecoration(
                  hintText:
                      'Add details on size, recurrence, or potential immediate harm'),
            ),
            _label('Incident Location *', hint: 'GPS Locked'),
            AppCard(
              child: Column(children: [
                const TextField(
                  decoration: InputDecoration(
                    hintText: 'Jinja Road, near Nakawa Market',
                    prefixIcon:
                        Icon(Icons.location_on, color: Color(0xFFB3261E)),
                  ),
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: () {}, // TODO: geolocator
                  icon: const Icon(Icons.my_location),
                  label: const Text('Use Current GPS Location'),
                ),
                const SizedBox(height: 12),
                Container(
                  height: 120,
                  decoration: BoxDecoration(
                      color: const Color(0xFFDDE7DF),
                      borderRadius: BorderRadius.circular(12)),
                  child: const Center(
                      child: Text('Map preview (flutter_map later)',
                          style: TextStyle(color: AppColors.muted))),
                ),
              ]),
            ),
            _label('Urgency Level *', hint: 'Severity assessment'),
            Row(children: [
              for (var i = 0; i < _urg.length; i++) ...[
                Expanded(
                  child: ChoiceChip(
                    label: SizedBox(
                        width: double.infinity,
                        child: Text(_urg[i], textAlign: TextAlign.center)),
                    selected: _urgency == i,
                    selectedColor:
                        i == 2 ? const Color(0xFFFFDAD6) : AppColors.mintSoft,
                    onSelected: (_) => setState(() => _urgency = i),
                  ),
                ),
                if (i < 2) const SizedBox(width: 8),
              ]
            ]),
            const SizedBox(height: 16),
            AppCard(
              child: Row(children: [
                Checkbox(
                    value: _confirm,
                    onChanged: (v) => setState(() => _confirm = v ?? false)),
                const Expanded(
                  child: Text(
                      'I confirm this report details an authentic community issue observed firsthand. I agree to share geodata for cleanup coordination.',
                      style: TextStyle(fontSize: 12, height: 1.4)),
                ),
              ]),
            ),
          ]),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: FilledButton.icon(
            onPressed: _confirm
                ? () {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                        content: Text('Report submitted. Thank you!')));
                    context.go('/reports');
                  }
                : null,
            icon: const Icon(Icons.send_outlined),
            label: const Text('Submit Environmental Report'),
          ),
        ),
      ),
    );
  }
}