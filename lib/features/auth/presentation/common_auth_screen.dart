import 'package:material_ui/material_ui.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/widgets/society_ui.dart';
import '../../home/home_screen.dart';
import '../../society/presentation/link_society_screen.dart';
import '../../society/presentation/pending_approval_screen.dart';
import '../data/society_api_manager.dart';

class CommonAuthScreen extends StatefulWidget {
  const CommonAuthScreen({super.key, required this.api});
  final SocietyApiManager api;
  @override
  State<CommonAuthScreen> createState() => _CommonAuthScreenState();
}

class _CommonAuthScreenState extends State<CommonAuthScreen> {
  bool _busy = false;

  Future<void> _signIn() async {
    String? token = 'local-demo-google-token';
    if (!widget.api.demoMode) {
      final controller = TextEditingController();
      token = await showDialog<String>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Google sign in'),
          content: TextField(
            controller: controller,
            minLines: 2,
            maxLines: 4,
            decoration: const InputDecoration(labelText: 'Google ID token'),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, controller.text.trim()),
              child: const Text('Continue'),
            ),
          ],
        ),
      );
      controller.dispose();
    }
    if (token == null || token.isEmpty || !mounted) return;
    setState(() => _busy = true);
    try {
      await widget.api.signInWithGoogle(token);
      final account = await widget.api.fetchCurrentAccount();
      if (!mounted) return;
      final data = account['data'];
      final user = data is Map<String, dynamic> ? data : account;
      final memberships = user['memberships'];
      final list = memberships is List ? memberships : const [];
      if (list.isEmpty) {
        await Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => LinkSocietyScreen(api: widget.api)),
        );
      } else if (list.any(
        (m) =>
            m is Map &&
            ['active', 'approved'].contains(
              (m['status'] ?? m['membership_status'] ?? '')
                  .toString()
                  .toLowerCase(),
            ),
      )) {
        await Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => HomeScreen(api: widget.api)),
        );
      } else {
        await Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (_) => PendingApprovalScreen(api: widget.api),
          ),
        );
      }
    } catch (error) {
      if (mounted)
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(error.toString())));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.center,
          colors: [AppColors.indigo, AppColors.indigo],
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const Expanded(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SocietyBuildingMark(size: 112),
                    SizedBox(height: 20),
                    Text(
                      'MY SOCIETY',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 25,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 3,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              width: double.infinity,
              padding: EdgeInsets.fromLTRB(
                24,
                28,
                24,
                28 + MediaQuery.viewPaddingOf(context).bottom,
              ),
              decoration: const BoxDecoration(
                color: Color(0xFFF2F1FF),
                borderRadius: BorderRadius.vertical(top: Radius.circular(42)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Welcome Home!',
                    style: TextStyle(
                      color: AppColors.navy,
                      fontSize: 29,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    'Sign in with Google, then enter your MYCT Society Code or explore as a Normal User.',
                    style: TextStyle(
                      color: Color(0xFF586080),
                      fontSize: 15,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 22),
                  SizedBox(
                    height: 58,
                    child: FilledButton.icon(
                      onPressed: _busy ? null : _signIn,
                      icon: _busy
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Text(
                              'G',
                              style: TextStyle(
                                color: Color(0xFF4285F4),
                                fontSize: 24,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                      label: Text(
                        _busy
                            ? 'Connecting…'
                            : 'Continue with Google (I Have a Society)',
                        textAlign: TextAlign.center,
                      ),
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: AppColors.navy,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 56,
                    child: OutlinedButton.icon(
                      onPressed: () => Navigator.of(context).pushReplacement(
                        MaterialPageRoute(
                          builder: (_) => HomeScreen(api: widget.api),
                        ),
                      ),
                      icon: const Icon(Icons.public_rounded),
                      label: const FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          'Continue as Normal User (Skip Society Code)',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 14),
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFF0877B0),
                        side: const BorderSide(
                          color: Color(0xFF91D5F7),
                          width: 2,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 17),
                  const Text(
                    'Terms & Conditions • Privacy Policy',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Color(0xFF747993), fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
