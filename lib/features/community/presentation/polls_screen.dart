import 'package:material_ui/material_ui.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/widgets/society_ui.dart';

class PollsScreen extends StatefulWidget {
  const PollsScreen({super.key});
  @override
  State<PollsScreen> createState() => _PollsScreenState();
}

class _PollsScreenState extends State<PollsScreen> {
  int _selected = 0;
  bool _submitted = false;
  final _options = const [
    ('Diwali Celebration', 54),
    ('Cultural Night', 22),
    ('Food Festival', 16),
    ('Sports Day', 8),
  ];
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
    children: [
      const SocietyHeader(subtitle: 'Polls & Voting', back: true),
      const SizedBox(height: 22),
      const ScreenTitle('Community Voice'),
      const SizedBox(height: 16),
      GlassPanel(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'What should be our next community event?',
              style: TextStyle(
                color: AppColors.navy,
                fontSize: 19,
                fontWeight: FontWeight.w900,
                height: 1.15,
              ),
            ),
            const SizedBox(height: 16),
            for (var i = 0; i < _options.length; i++) ...[
              _pollOption(i),
              const SizedBox(height: 9),
            ],
            const SizedBox(height: 10),
            GradientActionButton(
              label: _submitted ? 'Vote Submitted ✓' : 'Submit Vote',
              onPressed: _submitted
                  ? null
                  : () => setState(() => _submitted = true),
            ),
          ],
        ),
      ),
    ],
  );

  Widget _pollOption(int i) {
    final option = _options[i];
    final chosen = i == _selected;
    return InkWell(
      onTap: _submitted ? null : () => setState(() => _selected = i),
      borderRadius: BorderRadius.circular(17),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: .82),
          borderRadius: BorderRadius.circular(17),
          border: Border.all(
            color: chosen ? AppColors.purple : Colors.white,
            width: chosen ? 1.7 : 1,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                option.$1,
                style: const TextStyle(
                  color: AppColors.navy,
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                ),
              ),
            ),
            Text(
              '${option.$2}%',
              style: const TextStyle(
                color: AppColors.purple,
                fontSize: 16,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
