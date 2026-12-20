import 'package:material_ui/material_ui.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/widgets/society_ui.dart';

class OffersScreen extends StatefulWidget {
  const OffersScreen({super.key});
  @override
  State<OffersScreen> createState() => _OffersScreenState();
}

class _OffersScreenState extends State<OffersScreen> {
  String _filter = 'All';
  final Set<String> _copied = {};
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
    children: [
      const SocietyHeader(subtitle: 'Green Valley Privileges'),
      const SizedBox(height: 22),
      const ScreenTitle(
        'Exclusive Offers',
        subtitle: 'Special privileges for Green Valley residents.',
      ),
      const SizedBox(height: 16),
      SizedBox(
        height: 40,
        child: ListView(
          scrollDirection: Axis.horizontal,
          children: ['All', 'Food', 'Grocery', 'Healthcare', 'Home Services']
              .map(
                (item) => Padding(
                  padding: const EdgeInsets.only(right: 9),
                  child: ChoiceChip(
                    label: Text(item),
                    selected: _filter == item,
                    onSelected: (_) => setState(() => _filter = item),
                    selectedColor: AppColors.navy,
                    labelStyle: TextStyle(
                      color: _filter == item ? Colors.white : AppColors.navy,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              )
              .toList(),
        ),
      ),
      const SizedBox(height: 18),
      Container(
        padding: const EdgeInsets.all(22),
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
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
              decoration: BoxDecoration(
                color: Colors.white24,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                '★ FEATURED PRIVILEGE',
                style: TextStyle(
                  color: Color(0xFFFFE58A),
                  fontWeight: FontWeight.w900,
                  fontSize: 11,
                ),
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              '30% Off Weekend Wellness & Spa',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              'Valid across Panvel & Navi Mumbai partner outlets.',
              style: TextStyle(color: Colors.white70, fontSize: 13),
            ),
            const SizedBox(height: 16),
            OutlinedButton(
              onPressed: () => _copy('WELLNESS30'),
              style: OutlinedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: AppColors.indigo,
              ),
              child: const Text('Claim WELLNESS30'),
            ),
          ],
        ),
      ),
      const SizedBox(height: 16),
      _offer(
        '🍛',
        'Urban Tadka Fine Dining',
        'Flat 25% off on family dining & weekend buffet.',
        '25% OFF',
        'MYCTFOOD25',
        '31 Dec 2026',
        const Color(0xFFF29600),
      ),
      _offer(
        '🥑',
        'Nature’s Basket Fresh',
        'Instant ₹300 off on organic grocery orders above ₹1,499.',
        '₹300 OFF',
        'FRESH300',
        '15 Dec 2026',
        const Color(0xFF009B70),
      ),
      _offer(
        '🩺',
        'Apollo Diagnostics & Pharmacy',
        'Full body health checkup & home sample collection.',
        '20% OFF',
        'CARE20',
        '31 Dec 2026',
        const Color(0xFF1789E8),
      ),
      _offer(
        '🧹',
        'Home Services',
        'Deep home cleaning, AC servicing & electrical repairs.',
        '15% OFF',
        'MYCTHOME15',
        '31 Dec 2026',
        AppColors.purple,
      ),
    ],
  );

  void _copy(String code) {
    setState(() => _copied.add(code));
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('Code $code copied')));
  }

  Widget _offer(
    String emoji,
    String title,
    String detail,
    String discount,
    String code,
    String expiry,
    Color color,
  ) => Padding(
    padding: const EdgeInsets.only(bottom: 14),
    child: GlassPanel(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 68,
                height: 68,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(emoji, style: const TextStyle(fontSize: 28)),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: AppColors.navy,
                        fontSize: 16,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      detail,
                      style: const TextStyle(
                        color: Color(0xFF586080),
                        fontSize: 12,
                        height: 1.25,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFEDCF),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  discount,
                  style: const TextStyle(
                    color: Color(0xFF9F4D10),
                    fontWeight: FontWeight.w900,
                    fontSize: 11,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 13),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              border: Border.all(
                color: AppColors.violet,
                style: BorderStyle.solid,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Text(
                  code,
                  style: const TextStyle(
                    color: AppColors.purple,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Exp: $expiry',
                    style: const TextStyle(
                      color: Color(0xFF68708E),
                      fontSize: 11,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () => _copy(code),
                  child: Text(_copied.contains(code) ? 'Copied' : 'Copy'),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
