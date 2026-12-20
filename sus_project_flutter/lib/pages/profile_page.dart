import 'dart:async';

import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../services/sustainability_service.dart';
import '../theme.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});
  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  bool _notify = true, _gps = true, _emailUpdates = false, _anonymous = false;
  bool _cleanups = true, _waste = true, _water = false, _energy = false;
  String _lang = 'English';
  bool _profileDirty = false;
  bool _syncingProfile = false;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    sustainabilityService.addListener(_onDashboardChanged);
    _name.addListener(_markProfileDirty);
    _phone.addListener(_markProfileDirty);
    unawaited(sustainabilityService.startWatching());
    _onDashboardChanged();
  }

  @override
  void dispose() {
    sustainabilityService.removeListener(_onDashboardChanged);
    _name.dispose();
    _email.dispose();
    _phone.dispose();
    super.dispose();
  }

  void _markProfileDirty() {
    if (!_syncingProfile) _profileDirty = true;
  }

  void _onDashboardChanged() {
    final profile = sustainabilityService.dashboard?.profile;
    if (profile != null && !_profileDirty) {
      _syncingProfile = true;
      _name.text = profile.fullName;
      _email.text = profile.email;
      _phone.text = profile.phone ?? '';
      _syncingProfile = false;
    }
    if (mounted) setState(() {});
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    FocusScope.of(context).unfocus();
    try {
      await sustainabilityService.updateProfile(
        fullName: _name.text.trim(),
        phone: _phone.text.trim().isEmpty ? null : _phone.text.trim(),
      );
      if (!mounted) return;
      setState(() => _profileDirty = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Your profile has been saved.')),
      );
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not save your profile: $error')),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _logout() async {
    final yes = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Leave GreenNeighbour?'),
        content: const Text(
          'You will be signed out of your GreenNeighbour account.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Log out'),
          ),
        ],
      ),
    );
    if (yes != true) return;
    try {
      await AuthService.signOut();
      await sustainabilityService.stopWatching();
      if (mounted) {
        Navigator.of(context).popUntil((route) => route.isFirst);
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not log out: $error')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final dashboard = sustainabilityService.dashboard;
    final profile = dashboard?.profile;
    return Container(
      decoration: const BoxDecoration(gradient: AppColors.bgGradient),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white,
          title: const Text('My GreenNeighbour Profile'),
        ),
        body: ListView(
          padding: const EdgeInsets.all(14),
          children: [
            if (profile == null && sustainabilityService.error != null)
              TextButton(
                onPressed: () => sustainabilityService.retryWatching(),
                child: Text(
                  'Could not load your profile: ${sustainabilityService.error}. Tap to retry.',
                ),
              ),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: AppColors.dark,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: [
                  Stack(
                    children: [
                      const CircleAvatar(
                        radius: 43,
                        backgroundColor: Colors.white,
                        child: Icon(
                          Icons.person,
                          size: 54,
                          color: AppColors.dark,
                        ),
                      ),
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: CircleAvatar(
                          radius: 15,
                          backgroundColor: AppColors.lime,
                          child: const Icon(
                            Icons.eco,
                            size: 17,
                            color: AppColors.dark,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 9),
                  Text(
                    profile?.fullName ?? 'Loading profile…',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const Text(
                    'GreenNeighbour Citizen',
                    style: TextStyle(color: Colors.white70),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _MiniStat(
                        value: '${profile?.activityCount ?? 0}',
                        label: 'Activities',
                      ),
                      _MiniStat(
                        value: '${dashboard?.rewards.length ?? 0}',
                        label: 'Rewards',
                      ),
                      _MiniStat(
                        value: '${profile?.points ?? 0}',
                        label: 'Green points',
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            _section('Personal information', Icons.badge_outlined, [
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    _field(
                      _name,
                      'Full name',
                      Icons.person_outline,
                      validator: (v) => (v == null || v.trim().length < 2)
                          ? 'Enter your name'
                          : null,
                    ),
                    _field(
                      _email,
                      'Email address',
                      Icons.email_outlined,
                      keyboard: TextInputType.emailAddress,
                      readOnly: true,
                      validator: (v) =>
                          (v == null ||
                              !RegExp(
                                r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
                              ).hasMatch(v.trim()))
                          ? 'Enter a valid email address'
                          : null,
                    ),
                    _field(
                      _phone,
                      'Phone number',
                      Icons.phone_outlined,
                      keyboard: TextInputType.phone,
                      validator: (v) =>
                          (v != null &&
                              v.trim().isNotEmpty &&
                              v.replaceAll(RegExp(r'\D'), '').length < 10)
                          ? 'Enter a valid phone number'
                          : null,
                    ),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('User ID'),
                      subtitle: SelectableText(
                        profile?.authUserId.toString() ?? 'Loading account ID…',
                      ),
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: _saving ? null : _save,
                        icon: const Icon(Icons.save_outlined),
                        label: Text(_saving ? 'Saving…' : 'Save profile'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.mid,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 13),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ]),
            _section(
              'Neighbourhood preferences',
              Icons.volunteer_activism_outlined,
              [
                _toggle(
                  'Notify me about local clean-up drives',
                  _cleanups,
                  (v) => setState(() => _cleanups = v),
                ),
                _toggle(
                  'Waste segregation and recycling tips',
                  _waste,
                  (v) => setState(() => _waste = v),
                ),
                _toggle(
                  'Water conservation updates',
                  _water,
                  (v) => setState(() => _water = v),
                ),
                _toggle(
                  'Energy-saving initiatives',
                  _energy,
                  (v) => setState(() => _energy = v),
                ),
              ],
            ),
            _section('App settings', Icons.settings_outlined, [
              _toggle(
                'Push notifications',
                _notify,
                (v) => setState(() => _notify = v),
              ),
              _toggle(
                'Use device location for nearby issues',
                _gps,
                (v) => setState(() => _gps = v),
              ),
              _toggle(
                'Email updates about report status',
                _emailUpdates,
                (v) => setState(() => _emailUpdates = v),
              ),
              _toggle(
                'Submit reports anonymously by default',
                _anonymous,
                (v) => setState(() => _anonymous = v),
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text(
                  'Language',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: const Text('Choose your preferred app language'),
                trailing: DropdownButton<String>(
                  value: _lang,
                  items: ['English', 'తెలుగు', 'हिन्दी', 'தமிழ்']
                      .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),
                  onChanged: (v) => setState(() => _lang = v ?? _lang),
                ),
              ),
            ]),
            _section('Your sustainability activity', Icons.eco_outlined, [
              _ActivityRow(
                icon: Icons.delete_sweep_outlined,
                title: 'Activities submitted',
                value: '${profile?.activityCount ?? 0}',
              ),
              _ActivityRow(
                icon: Icons.emoji_events_outlined,
                title: 'Rewards earned',
                value: '${dashboard?.rewards.length ?? 0}',
              ),
              _ActivityRow(
                icon: Icons.stars_outlined,
                title: 'Community points earned',
                value: '${profile?.points ?? 0}',
              ),
              const SizedBox(height: 6),
              const Text(
                'You earn 10 points for each submitted activity.',
                style: TextStyle(fontSize: 11, color: Colors.black54),
              ),
            ]),
            OutlinedButton.icon(
              onPressed: _logout,
              icon: const Icon(Icons.logout),
              label: const Text('Log out'),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white,
                side: const BorderSide(color: Colors.white70),
                padding: const EdgeInsets.symmetric(vertical: 13),
              ),
            ),
            const SizedBox(height: 12),
            const Center(
              child: Text(
                'GreenNeighbour • Clean Neighbourhoods, Sustainable Cities',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white70, fontSize: 11),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _section(String title, IconData icon, List<Widget> children) =>
      Container(
        margin: const EdgeInsets.only(top: 12),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(21),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: AppColors.green),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: AppColors.ink,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ...children,
          ],
        ),
      );

  Widget _field(
    TextEditingController c,
    String label,
    IconData icon, {
    TextInputType? keyboard,
    bool readOnly = false,
    String? Function(String?)? validator,
  }) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: TextFormField(
      controller: c,
      keyboardType: keyboard,
      readOnly: readOnly,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(13)),
      ),
    ),
  );

  Widget _toggle(String title, bool value, ValueChanged<bool> onChanged) =>
      SwitchListTile(
        contentPadding: EdgeInsets.zero,
        dense: true,
        activeColor: AppColors.green,
        title: Text(
          title,
          style: const TextStyle(
            color: AppColors.ink,
            fontWeight: FontWeight.w600,
            fontSize: 13,
          ),
        ),
        value: value,
        onChanged: onChanged,
      );
}

class _MiniStat extends StatelessWidget {
  final String value, label;
  const _MiniStat({required this.value, required this.label});
  @override
  Widget build(BuildContext context) => Column(
    children: [
      Text(
        value,
        style: const TextStyle(
          color: AppColors.lime,
          fontWeight: FontWeight.w900,
          fontSize: 20,
        ),
      ),
      Text(label, style: const TextStyle(color: Colors.white70, fontSize: 11)),
    ],
  );
}

class _ActivityRow extends StatelessWidget {
  final IconData icon;
  final String title, value;
  const _ActivityRow({
    required this.icon,
    required this.title,
    required this.value,
  });
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 7),
    child: Row(
      children: [
        Icon(icon, color: AppColors.green),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.w900,
            color: AppColors.mid,
            fontSize: 16,
          ),
        ),
      ],
    ),
  );
}
