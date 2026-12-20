import 'package:material_ui/material_ui.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/widgets/society_ui.dart';
import '../../auth/data/society_api_manager.dart';
import '../../auth/presentation/common_auth_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key, required this.api});
  final SocietyApiManager api;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.indigo, Color(0xFF493BC7)],
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: .12),
                  border: Border.all(color: Colors.white30),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: const Text(
                  '✦ GLASSMORPHISM COMMUNITY OS',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 12,
                  ),
                ),
              ),
              const Spacer(),
              const SocietyBuildingMark(size: 154),
              const SizedBox(height: 30),
              const Text(
                'MY SOCIETY',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 37,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Your Community. Your Convenience.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Color(0xFFD9D6FF), fontSize: 17),
              ),
              const Spacer(),
              GradientActionButton(
                label: 'Get Started  →',
                onPressed: () => Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (_) => CommonAuthScreen(api: api)),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
