import 'package:material_ui/material_ui.dart';

import '../../app/theme/app_colors.dart';
import '../auth/data/society_api_manager.dart';
import '../society/presentation/link_society_screen.dart';

enum MemberRole { admin, owner, tenant, resident }

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, this.api});

  final SocietyApiManager? api;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  MemberRole _role = MemberRole.admin;
  int _selectedTab = 0;

  String get _roleName => switch (_role) {
    MemberRole.admin => 'Admin',
    MemberRole.owner => 'Owner',
    MemberRole.tenant => 'Tenant',
    MemberRole.resident => 'Resident',
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.lavender, AppColors.ice, AppColors.pearl],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
                  children: [
                    _header(),
                    const SizedBox(height: 22),
                    _roleSelector(),
                    const SizedBox(height: 22),
                    _welcomeCard(),
                    const SizedBox(height: 22),
                    _sectionTitle('Society overview', 'Demo figures'),
                    const SizedBox(height: 12),
                    _statsGrid(),
                    const SizedBox(height: 24),
                    _sectionTitle('Quick actions', 'View all'),
                    const SizedBox(height: 12),
                    _actionsGrid(),
                    const SizedBox(height: 24),
                    _sectionTitle('Recent updates', 'See all'),
                    const SizedBox(height: 12),
                    _updatesCard(),
                  ],
                ),
              ),
              _bottomBar(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _header() => Row(
    children: [
      Container(
        width: 46,
        height: 46,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          gradient: const LinearGradient(
            colors: [AppColors.purple, AppColors.violet],
          ),
        ),
        child: const Icon(
          Icons.apartment_rounded,
          color: Colors.white,
          size: 25,
        ),
      ),
      const SizedBox(width: 12),
      const Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'MYCT',
              style: TextStyle(
                color: AppColors.navy,
                fontSize: 20,
                fontWeight: FontWeight.w800,
                letterSpacing: .4,
              ),
            ),
            Text(
              'Greenwood Residency',
              style: TextStyle(color: Color(0xFF77788C), fontSize: 12),
            ),
          ],
        ),
      ),
      IconButton.filledTonal(
        onPressed: () {
          if (widget.api == null) {
            _showMessage('Sign in to link a society.');
            return;
          }
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => LinkSocietyScreen(api: widget.api!),
            ),
          );
        },
        icon: const Icon(Icons.add_home_work_outlined),
        tooltip: 'Link society',
        style: IconButton.styleFrom(
          backgroundColor: Colors.white.withValues(alpha: .8),
          foregroundColor: AppColors.indigo,
        ),
      ),
      const SizedBox(width: 2),
      IconButton.filledTonal(
        onPressed: () => _showMessage('Notifications are demo-only.'),
        icon: const Icon(Icons.notifications_none_rounded),
        style: IconButton.styleFrom(
          backgroundColor: Colors.white.withValues(alpha: .8),
          foregroundColor: AppColors.indigo,
        ),
      ),
      const SizedBox(width: 4),
      CircleAvatar(
        backgroundColor: AppColors.indigo,
        child: Text(
          _role == MemberRole.admin ? 'A' : _roleName[0],
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    ],
  );

  Widget _roleSelector() => Container(
    padding: const EdgeInsets.all(5),
    decoration: BoxDecoration(
      color: Colors.white.withValues(alpha: .72),
      borderRadius: BorderRadius.circular(17),
      border: Border.all(color: Colors.white),
    ),
    child: Row(
      children: MemberRole.values.map((role) {
        final selected = _role == role;
        final label = switch (role) {
          MemberRole.admin => 'Admin',
          MemberRole.owner => 'Owner',
          MemberRole.tenant => 'Tenant',
          MemberRole.resident => 'Resident',
        };
        return Expanded(
          child: GestureDetector(
            onTap: () => setState(() => _role = role),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: selected ? AppColors.purple : Colors.transparent,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: selected ? Colors.white : AppColors.navy,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    ),
  );

  Widget _welcomeCard() => Container(
    padding: const EdgeInsets.all(22),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(25),
      gradient: const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [AppColors.indigo, AppColors.purple, AppColors.violet],
      ),
      boxShadow: [
        BoxShadow(
          color: AppColors.purple.withValues(alpha: .22),
          blurRadius: 24,
          offset: const Offset(0, 12),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Expanded(
              child: Text(
                'MONDAY, 7 DECEMBER',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.1,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: .14),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '$_roleName view',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        const Text(
          'Good morning, Aashi 👋',
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 7),
        const Text(
          'Your community, all in one place.',
          style: TextStyle(color: Colors.white70, fontSize: 13),
        ),
        const SizedBox(height: 22),
        Row(
          children: [
            Expanded(child: _welcomeMetric('₹ 1,250', 'Dues this month')),
            Container(width: 1, height: 36, color: Colors.white24),
            Expanded(child: _welcomeMetric('3', 'New updates')),
          ],
        ),
      ],
    ),
  );

  Widget _welcomeMetric(String value, String label) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        value,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 17,
          fontWeight: FontWeight.w800,
        ),
      ),
      const SizedBox(height: 3),
      Text(label, style: const TextStyle(color: Colors.white70, fontSize: 11)),
    ],
  );

  Widget _sectionTitle(String title, String action) => Row(
    children: [
      Expanded(
        child: Text(
          title,
          style: const TextStyle(
            color: AppColors.navy,
            fontSize: 17,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      TextButton(
        onPressed: () => _showMessage('$action is not connected yet.'),
        child: Text(
          action,
          style: const TextStyle(
            color: AppColors.purple,
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    ],
  );

  Widget _statsGrid() {
    final stats = [
      (Icons.people_alt_outlined, 'Families', '128', AppColors.purple),
      (
        Icons.account_balance_wallet_outlined,
        'Collected',
        '₹2.4L',
        const Color(0xFF22B887),
      ),
      (Icons.pending_actions_rounded, 'Pending', '12', const Color(0xFFF5B544)),
      (
        Icons.report_gmailerrorred_rounded,
        'Open issues',
        '4',
        const Color(0xFFF06C76),
      ),
    ];
    return GridView.count(
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.75,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: stats
          .map((stat) => _statCard(stat.$1, stat.$2, stat.$3, stat.$4))
          .toList(),
    );
  }

  Widget _statCard(IconData icon, String label, String value, Color color) =>
      Card(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(icon, size: 18, color: color),
                  const SizedBox(width: 7),
                  Text(
                    label,
                    style: const TextStyle(
                      color: Color(0xFF77788C),
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              Text(
                value,
                style: const TextStyle(
                  color: AppColors.navy,
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
      );

  Widget _actionsGrid() {
    final actions = [
      (Icons.campaign_outlined, 'Notices', AppColors.purple),
      (Icons.poll_outlined, 'Polls', const Color(0xFF0EA5E9)),
      (Icons.receipt_long_outlined, 'Payments', const Color(0xFF22B887)),
      (Icons.build_outlined, 'Complaints', const Color(0xFFF06C76)),
      (Icons.event_outlined, 'Events', const Color(0xFFEA8A27)),
      (Icons.emergency_outlined, 'Emergency', AppColors.indigo),
    ];
    return GridView.count(
      crossAxisCount: 3,
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      childAspectRatio: .98,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: actions
          .map(
            (item) => InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: () => _showMessage('${item.$2} screen is next to build.'),
              child: Card(
                margin: EdgeInsets.zero,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 43,
                      height: 43,
                      decoration: BoxDecoration(
                        color: item.$3.withValues(alpha: .11),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Icon(item.$1, color: item.$3, size: 22),
                    ),
                    const SizedBox(height: 9),
                    Text(
                      item.$2,
                      style: const TextStyle(
                        color: AppColors.navy,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
          .toList(),
    );
  }

  Widget _updatesCard() => Card(
    child: Column(
      children: [
        _updateRow(
          Icons.campaign_outlined,
          AppColors.purple,
          'Water supply maintenance',
          'Today · 10:30 AM',
        ),
        const Divider(height: 1, indent: 62),
        _updateRow(
          Icons.poll_outlined,
          const Color(0xFF0EA5E9),
          'Choose the new garden lights',
          'Yesterday · Poll open',
        ),
        const Divider(height: 1, indent: 62),
        _updateRow(
          Icons.event_outlined,
          const Color(0xFFEA8A27),
          'Community meet-up this Sunday',
          'Dec 10 · Clubhouse',
        ),
      ],
    ),
  );

  Widget _updateRow(
    IconData icon,
    Color color,
    String title,
    String subtitle,
  ) => ListTile(
    contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 4),
    leading: Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(
        color: color.withValues(alpha: .1),
        borderRadius: BorderRadius.circular(13),
      ),
      child: Icon(icon, size: 19, color: color),
    ),
    title: Text(
      title,
      style: const TextStyle(
        color: AppColors.navy,
        fontSize: 12,
        fontWeight: FontWeight.w700,
      ),
    ),
    subtitle: Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Text(
        subtitle,
        style: const TextStyle(color: Color(0xFF85869A), fontSize: 10),
      ),
    ),
    trailing: const Icon(
      Icons.chevron_right_rounded,
      color: Color(0xFF9A9AAC),
      size: 20,
    ),
    onTap: () => _showMessage('This update is sample content.'),
  );

  Widget _bottomBar() => Container(
    decoration: BoxDecoration(
      color: Colors.white,
      border: const Border(top: BorderSide(color: Color(0xFFECECF5))),
      boxShadow: [
        BoxShadow(color: AppColors.navy.withValues(alpha: .04), blurRadius: 12),
      ],
    ),
    child: NavigationBar(
      height: 68,
      selectedIndex: _selectedTab,
      onDestinationSelected: (index) {
        setState(() => _selectedTab = index);
        if (index != 0) {
          final labels = ['Home', 'Community', 'Payments', 'Profile'];
          _showMessage('${labels[index]} section is next to build.');
        }
      },
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.home_outlined),
          selectedIcon: Icon(Icons.home_rounded),
          label: 'Home',
        ),
        NavigationDestination(
          icon: Icon(Icons.groups_outlined),
          label: 'Community',
        ),
        NavigationDestination(
          icon: Icon(Icons.receipt_long_outlined),
          label: 'Payments',
        ),
        NavigationDestination(
          icon: Icon(Icons.person_outline_rounded),
          label: 'Profile',
        ),
      ],
    ),
  );

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}
