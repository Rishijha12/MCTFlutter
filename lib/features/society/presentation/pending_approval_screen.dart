import 'package:material_ui/material_ui.dart';

import '../../../app/theme/app_colors.dart';
import '../../auth/data/society_api_manager.dart';
import '../../auth/presentation/common_auth_screen.dart';

class PendingApprovalScreen extends StatelessWidget {
  const PendingApprovalScreen({super.key, required this.api});

  final SocietyApiManager api;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.lavender, AppColors.ice, AppColors.pearl],
        ),
      ),
      child: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(26),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const CircleAvatar(
                        radius: 34,
                        backgroundColor: Color(0x22F5B544),
                        child: Icon(
                          Icons.hourglass_top_rounded,
                          color: Color(0xFFAA7515),
                          size: 34,
                        ),
                      ),
                      const SizedBox(height: 18),
                      const Text(
                        'Approval required',
                        style: TextStyle(
                          color: AppColors.navy,
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'Your society membership is waiting for approval from the society administrator or HOF. Society features will open when your membership becomes active.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Color(0xFF77788C), height: 1.5),
                      ),
                      const SizedBox(height: 22),
                      OutlinedButton.icon(
                        onPressed: () async {
                          await api.signOut();
                          if (!context.mounted) return;
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                              builder: (_) => CommonAuthScreen(api: api),
                            ),
                          );
                        },
                        icon: const Icon(Icons.logout_rounded),
                        label: const Text('Return to sign in'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
