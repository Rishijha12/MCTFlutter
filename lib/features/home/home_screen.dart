import 'package:material_ui/material_ui.dart';

import '../../app/theme/app_colors.dart';
import '../../app/widgets/society_ui.dart';
import '../auth/data/society_api_manager.dart';
import '../community/presentation/polls_screen.dart';
import '../maintenance/presentation/maintenance_screen.dart';
import '../offers/presentation/offers_screen.dart';
import '../profile/presentation/profile_screen.dart';
import '../society/presentation/link_society_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, this.api});
  final SocietyApiManager? api;
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selected = 0;
  static const _tabs = ['Home', 'Offers', 'Services', 'Community', 'Profile'];
  static const _icons = [
    Icons.home_rounded,
    Icons.card_giftcard_rounded,
    Icons.auto_awesome,
    Icons.account_balance_rounded,
    Icons.person_rounded,
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SocietyBackground(
      child: SafeArea(
        child: IndexedStack(
          index: _selected,
          children: [
            _Dashboard(
              onSelect: (index) => setState(() => _selected = index),
              onLinkSociety: _linkSociety,
            ),
            const OffersScreen(),
            const MaintenanceScreen(),
            const PollsScreen(),
            const ProfileScreen(),
          ],
        ),
      ),
    ),
    bottomNavigationBar: _bottomBar(),
  );

  Widget _bottomBar() => SafeArea(
    top: false,
    minimum: const EdgeInsets.fromLTRB(20, 0, 20, 10),
    child: Container(
      height: 74,
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: const Color(0xFF303354),
        borderRadius: BorderRadius.circular(38),
        border: Border.all(color: Colors.white70),
        boxShadow: [
          BoxShadow(
            color: AppColors.indigo.withValues(alpha: .2),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: List.generate(_tabs.length, (index) {
          final selected = index == _selected;
          return Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _selected = index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                decoration: BoxDecoration(
                  color: selected ? AppColors.violet : Colors.transparent,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: selected
                      ? [
                          BoxShadow(
                            color: AppColors.violet.withValues(alpha: .35),
                            blurRadius: 12,
                          ),
                        ]
                      : null,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      _icons[index],
                      color: selected ? Colors.white : const Color(0xFF8790B3),
                      size: 20,
                    ),
                    const SizedBox(height: 3),
                    Text(
                      _tabs[index],
                      maxLines: 1,
                      style: TextStyle(
                        color: selected
                            ? Colors.white
                            : const Color(0xFFC2C4D2),
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    ),
  );

  void _linkSociety() {
    if (widget.api == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Society linking requires sign in.')),
      );
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => LinkSocietyScreen(api: widget.api!)),
    );
  }
}

class _Dashboard extends StatelessWidget {
  const _Dashboard({required this.onSelect, required this.onLinkSociety});
  final ValueChanged<int> onSelect;
  final VoidCallback onLinkSociety;
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
    children: [
      Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Good Morning, Rahul!',
                  style: TextStyle(
                    color: AppColors.navy,
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                Text(
                  'Welcome back to your community.',
                  style: TextStyle(color: Color(0xFF586080), fontSize: 13),
                ),
              ],
            ),
          ),
          IconButton.filledTonal(
            onPressed: () {},
            icon: const Icon(Icons.notifications_active_outlined),
            style: IconButton.styleFrom(backgroundColor: Colors.white70),
          ),
          const SizedBox(width: 5),
          Container(
            width: 44,
            height: 44,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.purple, AppColors.cyan],
              ),
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Colors.white, width: 2),
            ),
            child: const Text(
              'RS',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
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
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 11,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0x335DE5B4),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      '✓ Verified Resident',
                      style: TextStyle(
                        color: Color(0xFF9AFFD5),
                        fontWeight: FontWeight.w800,
                        fontSize: 11,
                      ),
                    ),
                  ),
                  const SizedBox(height: 9),
                  const Text(
                    'Green Valley Residency',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 19,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const Text(
                    'Tower A  |  Flat 1204',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 7,
                    children: ['MYCT-BLR-8842', '28 Nov 2026']
                        .map(
                          (text) => Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 9,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white24,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Text(
                              text,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            const Icon(
              Icons.apartment_rounded,
              size: 78,
              color: Color(0xFFD6D8F8),
            ),
          ],
        ),
      ),
      const SizedBox(height: 15),
      GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 4,
        mainAxisSpacing: 9,
        crossAxisSpacing: 9,
        childAspectRatio: .9,
        children: [
          _shortcut('🎁', 'Offers', () => onSelect(1), const Color(0xFFFFEFCF)),
          _shortcut(
            '🛠️',
            'Complaints',
            () => _message(
              context,
              'Complaints screen is not in the provided designs.',
            ),
            const Color(0xFFFFDDE2),
          ),
          _shortcut('📊', 'Polls', () => onSelect(3), const Color(0xFFE0DAFF)),
          _shortcut(
            '📢',
            'Notices',
            () => onSelect(3),
            const Color(0xFFD7F8FB),
          ),
          _shortcut(
            '🚨',
            'Emergency',
            () => _message(context, 'Emergency quick dial is not configured.'),
            const Color(0xFFFFDDE2),
          ),
          _shortcut(
            '💳',
            'Maintenance',
            () => onSelect(2),
            const Color(0xFFD6F7EB),
          ),
          _shortcut(
            '🔑',
            'Lost & Found',
            () => _message(
              context,
              'Lost & Found screen is not in the provided designs.',
            ),
            const Color(0xFFFFEFCF),
          ),
          _shortcut(
            '👥',
            'Directory',
            () => _message(
              context,
              'Directory screen is not in the provided designs.',
            ),
            const Color(0xFFE0DAFF),
          ),
        ],
      ),
      const SizedBox(height: 14),
      GlassPanel(
        padding: const EdgeInsets.all(15),
        child: Row(
          children: [
            const Icon(
              Icons.receipt_long_rounded,
              color: AppColors.purple,
              size: 30,
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'NOVEMBER 2026 MAINTENANCE',
                    style: TextStyle(
                      color: Color(0xFF586080),
                      fontSize: 11,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  SizedBox(height: 3),
                  Text(
                    '₹4,850.00',
                    style: TextStyle(
                      color: AppColors.navy,
                      fontSize: 25,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  Text(
                    'Flat 1204 • Auto-receipt ready',
                    style: TextStyle(color: Color(0xFF586080), fontSize: 12),
                  ),
                ],
              ),
            ),
            FilledButton(
              onPressed: () => onSelect(2),
              child: const Text('Pay Now'),
            ),
          ],
        ),
      ),
      const SizedBox(height: 13),
      GlassPanel(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            Row(
              children: [
                const Expanded(
                  child: Text(
                    '🚨 Emergency Quick Dial',
                    style: TextStyle(
                      color: Color(0xFFB42E3A),
                      fontWeight: FontWeight.w900,
                      fontSize: 15,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () => _message(
                    context,
                    'Emergency quick dial is not configured.',
                  ),
                  child: const Text('SOS →'),
                ),
              ],
            ),
            Row(
              children: [
                _emergency(context, '🛡️', 'Security'),
                _emergency(context, '🚑', 'Ambulance'),
                _emergency(context, '🚒', 'Fire'),
                _emergency(context, '🏢', 'Office'),
              ],
            ),
          ],
        ),
      ),
      const SizedBox(height: 11),
      Align(
        alignment: Alignment.centerLeft,
        child: TextButton.icon(
          onPressed: onLinkSociety,
          icon: const Icon(Icons.apartment_rounded),
          label: const Text('Link society'),
        ),
      ),
    ],
  );

  Widget _shortcut(
    String emoji,
    String label,
    VoidCallback action,
    Color tint,
  ) => InkWell(
    onTap: action,
    borderRadius: BorderRadius.circular(23),
    child: Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: .76),
        borderRadius: BorderRadius.circular(23),
        border: Border.all(color: Colors.white, width: 1.5),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 45,
            height: 45,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: tint,
              borderRadius: BorderRadius.circular(17),
            ),
            child: Text(emoji, style: const TextStyle(fontSize: 23)),
          ),
          const SizedBox(height: 5),
          Text(
            label,
            style: const TextStyle(
              color: AppColors.navy,
              fontSize: 10,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    ),
  );
  Widget _emergency(BuildContext context, String icon, String label) =>
      Expanded(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 3),
          child: InkWell(
            onTap: () => _message(context, '$label contact is not configured.'),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 9),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  Text(icon, style: const TextStyle(fontSize: 20)),
                  Text(
                    label,
                    style: const TextStyle(
                      color: AppColors.navy,
                      fontWeight: FontWeight.w800,
                      fontSize: 9,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
  static void _message(BuildContext context, String message) =>
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(message)));
}
