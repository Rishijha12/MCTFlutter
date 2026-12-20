import 'package:material_ui/material_ui.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/widgets/society_ui.dart';

class MaintenanceScreen extends StatefulWidget {
  const MaintenanceScreen({super.key});
  @override
  State<MaintenanceScreen> createState() => _MaintenanceScreenState();
}

class _MaintenanceScreenState extends State<MaintenanceScreen> {
  String _filter = 'All';
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.fromLTRB(20, 12, 20, 25),
    children: [
      const SocietyHeader(subtitle: 'Maintenance & Ledger'),
      const SizedBox(height: 18),
      const ScreenTitle(
        'Maintenance',
        subtitle: 'Transparent dues, instant UPI & verified payment history.',
      ),
      const SizedBox(height: 16),
      Row(
        children: [
          _summary('DUE NOW', '₹4,850', 'Nov 2026'),
          const SizedBox(width: 8),
          _summary('LAST PAID', '₹4,850', '24 Oct 2026', green: true),
          const SizedBox(width: 8),
          _summary('ON-TIME', '100%', 'FY 2026–27', purple: true),
        ],
      ),
      const SizedBox(height: 16),
      Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [AppColors.purple, AppColors.indigo],
          ),
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: Colors.white70),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'NOV 2026 • FLAT 1204 (3 BHK)',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      fontSize: 12,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 11,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white24,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'DUE 30 NOV',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      fontSize: 11,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                const Expanded(
                  child: Text(
                    '₹4,850.00',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      fontSize: 30,
                    ),
                  ),
                ),
                const Text(
                  'Late fee after 30 Nov: ₹150',
                  style: TextStyle(color: Colors.white70, fontSize: 11),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(13),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: .13),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Column(
                children: [
                  FeeRow('Society Maintenance & Security', '₹3,400'),
                  FeeRow('Water & STP Usage', '₹850'),
                  FeeRow('Sinking & Corpus Fund', '₹600'),
                ],
              ),
            ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              height: 54,
              child: FilledButton(
                onPressed: () =>
                    _message(context, 'Payment flow is not connected yet.'),
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: AppColors.indigo,
                ),
                child: const Text(
                  'Pay ₹4,850.00 Now',
                  style: TextStyle(fontWeight: FontWeight.w900),
                ),
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 17),
      Row(
        children: [
          const Expanded(
            child: Text(
              'Payment History',
              style: TextStyle(
                color: AppColors.navy,
                fontSize: 18,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          TextButton(onPressed: () {}, child: const Text('3 Receipts')),
        ],
      ),
      Wrap(
        spacing: 8,
        children: ['All', 'UPI', 'Card', 'NetBanking']
            .map(
              (x) => ChoiceChip(
                label: Text(x),
                selected: _filter == x,
                onSelected: (_) => setState(() => _filter = x),
                selectedColor: AppColors.navy,
                labelStyle: TextStyle(
                  color: _filter == x ? Colors.white : AppColors.navy,
                  fontWeight: FontWeight.w700,
                ),
              ),
            )
            .toList(),
      ),
      const SizedBox(height: 13),
      _receipt('October 2026', 'INV-2026-10 • 24 Oct 2026', 'UPI • GPay'),
      _receipt(
        'September 2026',
        'INV-2026-09 • 21 Sep 2026',
        'HDFC Credit Card',
      ),
      _receipt('August 2026', 'INV-2026-08 • 23 Aug 2026', 'UPI • PhonePe'),
    ],
  );

  Widget _summary(
    String label,
    String value,
    String caption, {
    bool green = false,
    bool purple = false,
  }) => Expanded(
    child: GlassPanel(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFF586080),
              fontSize: 10,
              fontWeight: FontWeight.w800,
            ),
          ),
          FittedBox(
            child: Text(
              value,
              style: TextStyle(
                color: purple ? AppColors.purple : AppColors.navy,
                fontWeight: FontWeight.w900,
                fontSize: 16,
              ),
            ),
          ),
          Text(
            caption,
            style: TextStyle(
              color: green ? const Color(0xFF09A879) : const Color(0xFF68708E),
              fontSize: 9,
            ),
          ),
        ],
      ),
    ),
  );
  Widget _receipt(String month, String invoice, String method) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: GlassPanel(
      padding: const EdgeInsets.all(15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  month,
                  style: const TextStyle(
                    color: AppColors.navy,
                    fontWeight: FontWeight.w900,
                    fontSize: 15,
                  ),
                ),
              ),
              const Text(
                '₹4,850',
                style: TextStyle(
                  color: AppColors.navy,
                  fontWeight: FontWeight.w900,
                  fontSize: 17,
                ),
              ),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: Text(
                  invoice,
                  style: const TextStyle(
                    color: Color(0xFF586080),
                    fontSize: 12,
                  ),
                ),
              ),
              const Text(
                '● Paid',
                style: TextStyle(
                  color: Color(0xFF12B889),
                  fontWeight: FontWeight.w800,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          const SizedBox(height: 7),
          const Text(
            'Maint ₹3,400 + Water ₹850 + Sinking ₹600',
            style: TextStyle(color: Color(0xFF68708E), fontSize: 11),
          ),
          const Divider(height: 17),
          Row(
            children: [
              Expanded(
                child: Text(
                  method,
                  style: const TextStyle(
                    color: AppColors.navy,
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                  ),
                ),
              ),
              TextButton(
                onPressed: () =>
                    _message(context, 'Invoice download is not connected yet.'),
                child: const Text('Invoice ↓'),
              ),
            ],
          ),
        ],
      ),
    ),
  );
  static void _message(BuildContext context, String message) =>
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(message)));
}

class FeeRow extends StatelessWidget {
  const FeeRow(this.label, this.amount);
  final String label;
  final String amount;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 2),
    child: Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: const TextStyle(color: Colors.white, fontSize: 12),
          ),
        ),
        Text(
          amount,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    ),
  );
}
