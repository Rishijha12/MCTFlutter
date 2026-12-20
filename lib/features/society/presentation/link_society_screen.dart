import 'package:material_ui/material_ui.dart';

import '../../../app/theme/app_colors.dart';
import '../../auth/data/society_api_manager.dart';
import '../../home/home_screen.dart';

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
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  Future<void> _verify() async {
    final code = _codeController.text.trim();
    if (code.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter your invitation code.')),
      );
      return;
    }
    setState(() {
      _busy = true;
      _result = null;
    });
    try {
      final result = await widget.api.verifyInvitationCode(
        code,
        demoRole: _demoRole,
      );
      if (mounted) setState(() => _result = result);
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(error.toString())));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Map<String, dynamic> get _payload {
    final data = _result?['data'];
    return data is Map<String, dynamic> ? data : (_result ?? {});
  }

  String _value(List<String> keys, {String fallback = '—'}) {
    for (final key in keys) {
      final value = _payload[key];
      if (value != null && value.toString().isNotEmpty) return value.toString();
    }
    return fallback;
  }

  bool get _isHof {
    final role = _value(['role', 'assigned_role'])
        .toLowerCase()
        .replaceAll('_', ' ');
    return role == 'hof' || role.contains('head of family');
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Link your society'),
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_rounded),
        onPressed: () => Navigator.of(context).maybePop(),
      ),
    ),
    body: Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.lavender, AppColors.ice, AppColors.pearl],
        ),
      ),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 30),
        children: [
          _stepHeader(),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Enter invitation code',
                    style: TextStyle(
                      color: AppColors.navy,
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Use the single use code shared by your society administrator.',
                    style: TextStyle(color: Color(0xFF77788C), height: 1.4),
                  ),
                  const SizedBox(height: 18),
                  TextField(
                    controller: _codeController,
                    textCapitalization: TextCapitalization.characters,
                    autocorrect: false,
                    decoration: const InputDecoration(
                      labelText: 'Invitation code',
                      hintText: 'e.g. HOF-GV-101',
                      prefixIcon: Icon(Icons.key_rounded),
                    ),
                  ),
                  if (widget.api.demoMode) ...[
                    const SizedBox(height: 14),
                    DropdownButtonFormField<String>(
                      initialValue: _demoRole,
                      decoration: const InputDecoration(
                        labelText: 'Demo assigned role',
                        prefixIcon: Icon(Icons.badge_outlined),
                      ),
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
                    const SizedBox(height: 8),
                    const Text(
                      'Demo mode accepts any non-empty code. Choose a role to preview its access path.',
                      style: TextStyle(color: Color(0xFF805A12), fontSize: 12),
                    ),
                  ],
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: FilledButton(
                      onPressed: _busy ? null : _verify,
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.purple,
                      ),
                      child: _busy
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : const Text('Validate invitation'),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (_result != null) ...[
            const SizedBox(height: 16),
            _membershipResult(),
          ],
          const SizedBox(height: 18),
          const Text(
            'What happens next',
            style: TextStyle(
              color: AppColors.navy,
              fontSize: 16,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 10),
          _roleInfo(
            Icons.verified_user_outlined,
            'HOF',
            'Membership activates after the invitation is validated.',
          ),
          const SizedBox(height: 9),
          _roleInfo(
            Icons.hourglass_top_rounded,
            'Tenant',
            'Approval is required before society access is active.',
          ),
          const SizedBox(height: 9),
          _roleInfo(
            Icons.people_alt_outlined,
            'Family member',
            'Approval is required before society access is active.',
          ),
        ],
      ),
    ),
  );

  Widget _stepHeader() => Row(
    children: [
      _step(Icons.check_rounded, 'Account', complete: true),
      _connector(),
      _step(Icons.key_rounded, 'Invitation', active: true),
      _connector(),
      _step(Icons.shield_outlined, 'Access'),
    ],
  );

  Widget _step(
    IconData icon,
    String title, {
    bool complete = false,
    bool active = false,
  }) {
    final color = complete || active
        ? AppColors.purple
        : const Color(0xFF9A9AAC);
    return Column(
      children: [
        CircleAvatar(
          radius: 18,
          backgroundColor: color.withValues(alpha: .12),
          child: Icon(icon, color: color, size: 19),
        ),
        const SizedBox(height: 5),
        Text(
          title,
          style: TextStyle(
            color: color,
            fontSize: 10,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  Widget _connector() => Expanded(
    child: Container(
      height: 1,
      margin: const EdgeInsets.only(bottom: 17),
      color: const Color(0xFFD7D6E5),
    ),
  );

  Widget _roleInfo(IconData icon, String title, String subtitle) => Card(
    child: ListTile(
      leading: Icon(icon, color: AppColors.purple),
      title: Text(
        title,
        style: const TextStyle(
          color: AppColors.navy,
          fontWeight: FontWeight.w700,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(color: Color(0xFF77788C)),
      ),
    ),
  );

  Widget _membershipResult() {
    final active = _isHof;
    final status = active ? 'Active' : 'Pending approval';
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  active ? Icons.check_circle : Icons.pending_actions,
                  color: active
                      ? const Color(0xFF22B887)
                      : const Color(0xFFF5B544),
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: Text(
                    active ? 'Society linked' : 'Approval required',
                    style: const TextStyle(
                      color: AppColors.navy,
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                Text(
                  status,
                  style: TextStyle(
                    color: active
                        ? const Color(0xFF168C67)
                        : const Color(0xFFAA7515),
                    fontWeight: FontWeight.w700,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
            const Divider(height: 24),
            _detail('Society', _value(['society_name', 'name'])),
            _detail('Assigned role', _value(['role', 'assigned_role'])),
            _detail('Flat', _value(['flat', 'flat_number', 'unit'])),
            const SizedBox(height: 12),
            if (active)
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => Navigator.of(context).pushReplacement(
                    MaterialPageRoute(
                      builder: (_) => HomeScreen(api: widget.api),
                    ),
                  ),
                  icon: const Icon(Icons.dashboard_outlined),
                  label: const Text('Continue to dashboard'),
                ),
              )
            else
              const Text(
                'Your membership will be available after approval.',
                style: TextStyle(
                  color: Color(0xFF77788C),
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _detail(String label, String value) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Row(
      children: [
        Expanded(
          child: Text(label, style: const TextStyle(color: Color(0xFF77788C))),
        ),
        Text(
          value,
          style: const TextStyle(
            color: AppColors.navy,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    ),
  );
}
