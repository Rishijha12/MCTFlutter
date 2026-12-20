import 'package:material_ui/material_ui.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/widgets/society_ui.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.fromLTRB(20, 12, 20, 25),
    children: [
      const SocietyHeader(subtitle: 'Resident Profile', back: true),
      const SizedBox(height: 17),
      Container(
        padding: const EdgeInsets.all(21),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.purple, AppColors.indigo],
          ),
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: Colors.white70),
        ),
        child: Column(
          children: [
            Container(
              width: 94,
              height: 94,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.cyan,
                border: Border.all(color: Colors.white, width: 4),
              ),
              child: const Text(
                'RS',
                style: TextStyle(
                  color: AppColors.navy,
                  fontSize: 30,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Rahul Sharma',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 5),
              decoration: BoxDecoration(
                color: Colors.white24,
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Text(
                '✓ VERIFIED SOCIETY RESIDENT',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  fontSize: 11,
                ),
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              '✉ rahul.sharma@gmail.com  •  ☎ +91 98765 43210',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white, fontSize: 12),
            ),
            const SizedBox(height: 14),
            OutlinedButton.icon(
              onPressed: () =>
                  _message(context, 'Profile editing is not connected yet.'),
              icon: const Icon(Icons.edit_outlined),
              label: const Text('Edit Profile'),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white,
                side: const BorderSide(color: Colors.white54),
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 16),
      GlassPanel(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Expanded(
                  child: Text(
                    'My House Details',
                    style: TextStyle(
                      color: AppColors.navy,
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                Text(
                  'MYCT-BLR-8842',
                  style: TextStyle(
                    color: AppColors.purple,
                    fontWeight: FontWeight.w900,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            const Text(
              'Green Valley Residency',
              style: TextStyle(color: Color(0xFF586080)),
            ),
            const SizedBox(height: 13),
            Row(
              children: [
                Expanded(child: _detail('BUILDING', 'Tower A')),
                const SizedBox(width: 9),
                Expanded(child: _detail('FLOOR', '12th Floor')),
              ],
            ),
            const SizedBox(height: 9),
            Row(
              children: [
                Expanded(child: _detail('FLAT', '1204')),
                const SizedBox(width: 9),
                Expanded(
                  child: _detail('OWNERSHIP', 'Owner • 3 BHK', purple: true),
                ),
              ],
            ),
          ],
        ),
      ),
      const SizedBox(height: 14),
      GlassPanel(
        child: Column(
          children: [
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Family Members (2)',
                    style: TextStyle(
                      color: AppColors.navy,
                      fontSize: 17,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                FilledButton(
                  onPressed: () => _message(
                    context,
                    'Add member flow is not connected yet.',
                  ),
                  child: const Text('+ Add Member'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(child: _family('Meera Sharma', 'Spouse')),
                const SizedBox(width: 10),
                Expanded(child: _family('Aarav Sharma', 'Son')),
              ],
            ),
          ],
        ),
      ),
      const SizedBox(height: 14),
      GlassPanel(
        padding: EdgeInsets.zero,
        child: Column(
          children: [
            _setting(context, 'Notifications'),
            const Divider(height: 1, indent: 18, endIndent: 18),
            _setting(context, 'Privacy & Security'),
            const Divider(height: 1, indent: 18, endIndent: 18),
            _setting(context, 'Help & Support'),
          ],
        ),
      ),
    ],
  );

  Widget _detail(String label, String value, {bool purple = false}) =>
      Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: .75),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(
                color: Color(0xFF6C7390),
                fontSize: 10,
                fontWeight: FontWeight.w800,
              ),
            ),
            Text(
              value,
              style: TextStyle(
                color: purple ? AppColors.purple : AppColors.navy,
                fontWeight: FontWeight.w900,
                fontSize: 13,
              ),
            ),
          ],
        ),
      );
  Widget _family(String name, String relation) => Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: Colors.white.withValues(alpha: .75),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          name,
          style: const TextStyle(
            color: AppColors.navy,
            fontWeight: FontWeight.w900,
            fontSize: 14,
          ),
        ),
        Text(relation, style: const TextStyle(color: Color(0xFF586080))),
        const SizedBox(height: 5),
        const Text(
          'Active Pass',
          style: TextStyle(
            color: Color(0xFF0EBA88),
            fontWeight: FontWeight.w800,
            fontSize: 12,
          ),
        ),
      ],
    ),
  );
  Widget _setting(BuildContext context, String title) => ListTile(
    title: Text(
      title,
      style: const TextStyle(
        color: AppColors.navy,
        fontWeight: FontWeight.w700,
      ),
    ),
    trailing: const Icon(Icons.chevron_right_rounded, color: Color(0xFF68708E)),
    onTap: () => _message(context, '$title is not connected yet.'),
  );
  static void _message(BuildContext context, String message) =>
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(message)));
}
