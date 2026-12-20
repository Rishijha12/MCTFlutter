import 'package:material_ui/material_ui.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/widgets/society_ui.dart';
import '../../auth/data/society_api_manager.dart';
import '../../home/home_screen.dart';
import 'pending_approval_screen.dart';

class LinkSocietyScreen extends StatefulWidget {
  const LinkSocietyScreen({super.key, required this.api});
  final SocietyApiManager api;
  @override
  State<LinkSocietyScreen> createState() => _LinkSocietyScreenState();
}

class _LinkSocietyScreenState extends State<LinkSocietyScreen> {
  final _codeController = TextEditingController();
  bool _busy = false;
  String _demoRole = 'HOF';
  Map<String, dynamic>? _result;

  @override
  void initState() {
    super.initState();
    if (widget.api.demoMode) _codeController.text = 'MYCT-BLR-8842';
  }

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  Future<void> _verify() async {
    final code = _codeController.text.trim();
    setState(() {
      _busy = true;
      _result = null;
    });
    try {
      final result = await widget.api.verifyInvitationCode(
        code,
        demoRole: _demoRole,
      );
      if (!mounted) return;
      setState(() => _result = result);
      final data = result['data'];
      final payload = data is Map<String, dynamic> ? data : result;
      final role = (payload['role'] ?? payload['assigned_role'] ?? '')
          .toString()
          .toLowerCase();
      if (role == 'hof' || role.contains('head of family')) {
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
    body: SocietyBackground(
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 30),
          children: [
            TextButton.icon(
              onPressed: () => Navigator.of(context).maybePop(),
              icon: const Icon(Icons.arrow_back_rounded),
              label: const Text('Back to Home'),
              style: TextButton.styleFrom(
                alignment: Alignment.centerLeft,
                padding: EdgeInsets.zero,
              ),
            ),
            const SizedBox(height: 18),
            const ScreenTitle(
              'Find Your Community',
              subtitle: 'Enter your unique MYCT code to unlock full resident services.',
            ),
            const SizedBox(height: 18),
            GlassPanel(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'MYCT SOCIETY CODE',
                    style: TextStyle(
                      color: AppColors.navy,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _codeController,
                          textCapitalization: TextCapitalization.characters,
                          autocorrect: false,
                          decoration: const InputDecoration(
                            hintText: 'MYCT-BLR-8842',
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.all(
                                Radius.circular(18),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton.filledTonal(
                        onPressed: () {},
                        icon: const Icon(Icons.qr_code_scanner_rounded),
                        style: IconButton.styleFrom(
                          backgroundColor: AppColors.ice,
                          minimumSize: const Size(52, 52),
                        ),
                      ),
                    ],
                  ),
                  if (widget.api.demoMode) ...[
                    const SizedBox(height: 11),
                    DropdownButtonFormField<String>(
                      initialValue: _demoRole,
                      decoration: const InputDecoration(labelText: 'Demo role'),
                      items: const [
                        DropdownMenuItem(value: 'HOF', child: Text('HOF')),
                        DropdownMenuItem(
                          value: 'Tenant',
                          child: Text('Tenant'),
                        ),
                        DropdownMenuItem(
                          value: 'Family Member',
                          child: Text('Family Member'),
                        ),
                      ],
                      onChanged: (role) {
                        if (role != null) setState(() => _demoRole = role);
                      },
                    ),
                  ],
                  const SizedBox(height: 14),
                  GradientActionButton(
                    label: _busy ? 'Verifying…' : 'Verify & Link Society',
                    onPressed: _busy ? null : _verify,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: .35),
                border: Border.all(color: const Color(0xFF17C991), width: 1.5),
                borderRadius: BorderRadius.circular(26),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 11,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0x2217C991),
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: const Text(
                      '✓ SAMPLE SOCIETY PREVIEW',
                      style: TextStyle(
                        color: Color(0xFF087F5B),
                        fontWeight: FontWeight.w900,
                        fontSize: 11,
                      ),
                    ),
                  ),
                  const SizedBox(height: 11),
                  const Text(
                    'Green Valley Residency',
                    style: TextStyle(
                      color: AppColors.navy,
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Tower A • Flat 1204 • MYCT-BLR-8842',
                    style: TextStyle(color: Color(0xFF586080)),
                  ),
                  const SizedBox(height: 14),
                  GradientActionButton(
                    label: 'Activate Society Mode  →',
                    onPressed: _busy ? null : _verify,
                  ),
                ],
              ),
            ),
            if (_result != null) ...[
              const SizedBox(height: 14),
              const Text(
                'Society code verified.',
                style: TextStyle(
                  color: Color(0xFF087F5B),
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
            const SizedBox(height: 14),
            OutlinedButton(
              onPressed: () => Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (_) => HomeScreen(api: widget.api)),
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.navy,
                backgroundColor: Colors.white54,
                padding: const EdgeInsets.symmetric(vertical: 15),
              ),
              child: const Text(
                "Don't have a code? Continue as Normal User →",
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
