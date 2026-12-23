import "package:flutter/material.dart";

import "../app.dart";
import "../models/adopter.dart";
import "admin_screen.dart";
import "dog_names_screen.dart";
import "my_requests_screen.dart";

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _address = TextEditingController();
  final _notes = TextEditingController();
  String _housing = 'House';
  bool _hasOtherPets = false;
  bool _loaded = false;

  @override
  void dispose() { _name.dispose(); _email.dispose(); _phone.dispose(); _address.dispose(); _notes.dispose(); super.dispose(); }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_loaded) return;
    final a = AppStateScope.of(context).adopter;
    _name.text = a.fullName; _email.text = a.email; _phone.text = a.phone; _address.text = a.address; _notes.text = a.notes;
    _housing = a.housingType; _hasOtherPets = a.hasOtherPets; _loaded = true;
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    await AppStateScope.of(context).saveAdopter(Adopter(
      fullName: _name.text.trim(), email: _email.text.trim(), phone: _phone.text.trim(),
      address: _address.text.trim(), housingType: _housing, hasOtherPets: _hasOtherPets, notes: _notes.text.trim(),
    ));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Profile saved')));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      children: [
        Text('Profile', style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800)),
        const SizedBox(height: 4),
        Text('Register as an adopter to make requests faster.', style: theme.textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant)),
        const SizedBox(height: 16),
        Card(child: Padding(padding: const EdgeInsets.all(16), child: Form(key: _formKey, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Adopter registration', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 14),
          TextFormField(controller: _name, decoration: const InputDecoration(labelText: 'Full name', prefixIcon: Icon(Icons.person_outline)), validator: (v) => (v == null || v.trim().isEmpty) ? 'Name is required' : null),
          const SizedBox(height: 12),
          TextFormField(controller: _email, decoration: const InputDecoration(labelText: 'Email', prefixIcon: Icon(Icons.email_outlined)), keyboardType: TextInputType.emailAddress, validator: (v) { final s=(v??'').trim(); if(s.isEmpty) return 'Email is required'; if(!s.contains('@')) return 'Enter a valid email'; return null; }),
          const SizedBox(height: 12),
          TextFormField(controller: _phone, decoration: const InputDecoration(labelText: 'Phone', prefixIcon: Icon(Icons.phone_outlined)), keyboardType: TextInputType.phone, validator: (v) => (v == null || v.trim().length < 8) ? 'Enter a valid phone' : null),
          const SizedBox(height: 12),
          TextFormField(controller: _address, decoration: const InputDecoration(labelText: 'Address / City', prefixIcon: Icon(Icons.location_on_outlined))),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            value: _housing,
            decoration: const InputDecoration(labelText: 'Housing type', prefixIcon: Icon(Icons.home_outlined)),
            items: const [DropdownMenuItem(value: 'House', child: Text('House')), DropdownMenuItem(value: 'Apartment', child: Text('Apartment')), DropdownMenuItem(value: 'Farm', child: Text('Farm')), DropdownMenuItem(value: 'Other', child: Text('Other'))],
            onChanged: (v) => setState(() => _housing = v ?? 'House'),
          ),
          const SizedBox(height: 8),
          SwitchListTile.adaptive(contentPadding: EdgeInsets.zero, title: const Text('I have other pets at home'), value: _hasOtherPets, onChanged: (v) => setState(() => _hasOtherPets = v)),
          TextFormField(controller: _notes, decoration: const InputDecoration(labelText: 'Notes (optional)', alignLabelWithHint: true), maxLines: 3),
          const SizedBox(height: 14),
          Align(alignment: Alignment.centerRight, child: FilledButton.icon(onPressed: _save, icon: const Icon(Icons.save_outlined), label: const Text('Save profile'))),
        ])))),
        const SizedBox(height: 18),
        Text('More', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        _NavTile(icon: Icons.assignment_outlined, title: 'My adoption requests', subtitle: 'Track your request status', onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const MyRequestsScreen()))),
        _NavTile(icon: Icons.admin_panel_settings_outlined, title: 'Admin dashboard', subtitle: 'Review and manage requests (demo)', onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AdminScreen()))),
        _NavTile(icon: Icons.badge_outlined, title: 'Dog names', subtitle: 'Preserved dog names page with search', onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const DogNamesScreen()))),
      ],
    );
  }
}

class _NavTile extends StatelessWidget {
  const _NavTile({required this.icon, required this.title, required this.subtitle, required this.onTap});
  final IconData icon; final String title; final String subtitle; final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return Card(margin: const EdgeInsets.only(bottom: 10), child: ListTile(
      leading: Icon(icon), title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(subtitle), trailing: const Icon(Icons.chevron_right), onTap: onTap,
    ));
  }
}
