import 'package:material_ui/material_ui.dart';

import '../../../app/theme/app_colors.dart';
import '../../home/home_screen.dart';
import '../data/society_api_manager.dart';
import '../../society/presentation/link_society_screen.dart';
import '../../society/presentation/pending_approval_screen.dart';

class CommonAuthScreen extends StatefulWidget {
  const CommonAuthScreen({super.key, required this.api});

  final SocietyApiManager api;

  @override
  State<CommonAuthScreen> createState() => _CommonAuthScreenState();
}

class _CommonAuthScreenState extends State<CommonAuthScreen> {
  bool _busy = false;

  Future<void> _continueWithGoogle() async {
    String? token = 'local-demo-google-token';
    if (!widget.api.demoMode) {
      final tokenController = TextEditingController();
      token = await showDialog<String>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Google sign in'),
          content: TextField(
            controller: tokenController,
            minLines: 2,
            maxLines: 4,
            decoration: const InputDecoration(
              labelText: 'Google ID token',
              hintText: 'Paste the ID token returned by Google Sign-In',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () =>
                  Navigator.pop(context, tokenController.text.trim()),
              child: const Text('Continue'),
            ),
          ],
        ),
      );
      tokenController.dispose();
    }
    if (token == null || token.isEmpty || !mounted) return;

    setState(() => _busy = true);
    try {
      await widget.api.signInWithGoogle(token);
      final account = await widget.api.fetchCurrentAccount();
      if (!mounted) return;
      final memberships = _readMemberships(account);
      if (memberships.isEmpty) {
        await Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => LinkSocietyScreen(api: widget.api)),
        );
      } else if (memberships.any(_isActiveMembership)) {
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
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(error.toString())));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  List<dynamic> _readMemberships(Map<String, dynamic> account) {
    final data = account['data'];
    final user = data is Map<String, dynamic> ? data : account;
    final memberships = user['memberships'];
    return memberships is List ? memberships : const [];
  }

  bool _isActiveMembership(dynamic membership) {
    if (membership is! Map<String, dynamic>) return false;
    final status =
        (membership['status'] ?? membership['membership_status'] ?? '')
            .toString()
            .toLowerCase();
    return status == 'active' || status == 'approved';
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.lavender, AppColors.ice, AppColors.pearl],
        ),
      ),
      child: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 430),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    height: 76,
                    width: 76,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(25),
                      gradient: const LinearGradient(
                        colors: [AppColors.indigo, AppColors.violet],
                      ),
                    ),
                    child: const Icon(
                      Icons.apartment_rounded,
                      color: Colors.white,
                      size: 38,
                    ),
                  ),
                  const SizedBox(height: 28),
                  const Text(
                    'MYCT Society',
                    style: TextStyle(
                      color: AppColors.navy,
                      fontSize: 30,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'One account for your community. Sign in to link your society and get the access assigned to you.',
                    style: TextStyle(
                      color: Color(0xFF686B82),
                      fontSize: 15,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 30),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(22),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Common authentication',
                            style: TextStyle(
                              color: AppColors.navy,
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'We check your Google account and load your existing profile, or create it when you sign in for the first time. Your Google Sign-In integration supplies a secure ID token to MYCT.',
                            style: TextStyle(
                              color: Color(0xFF77788C),
                              height: 1.45,
                            ),
                          ),
                          const SizedBox(height: 20),
                          SizedBox(
                            height: 52,
                            child: FilledButton.icon(
                              onPressed: _busy ? null : _continueWithGoogle,
                              icon: _busy
                                  ? const SizedBox(
                                      width: 18,
                                      height: 18,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : const Icon(
                                      Icons.g_mobiledata_rounded,
                                      size: 27,
                                    ),
                              label: Text(
                                _busy
                                    ? 'Connecting…'
                                    : widget.api.demoMode
                                    ? 'Continue in demo mode'
                                    : 'Connect Google account',
                              ),
                              style: FilledButton.styleFrom(
                                backgroundColor: AppColors.indigo,
                                foregroundColor: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (widget.api.demoMode) ...[
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFF4D8),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Row(
                        children: [
                          Icon(
                            Icons.science_outlined,
                            color: Color(0xFFAA7515),
                          ),
                          SizedBox(width: 9),
                          Expanded(
                            child: Text(
                              'Demo mode: Google and server validation are bypassed.',
                              style: TextStyle(
                                color: Color(0xFF805A12),
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  const SizedBox(height: 18),
                  const Text(
                    'Secure sign in · Role based access',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Color(0xFF77788C), fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
