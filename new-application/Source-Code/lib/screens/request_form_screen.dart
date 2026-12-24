import 'package:material_ui/material_ui.dart';

import '../app.dart';
import '../models/pet.dart';

class RequestFormScreen extends StatefulWidget {
  const RequestFormScreen({super.key, required this.petId});
  final String petId;
  @override
  State<RequestFormScreen> createState() => _RequestFormScreenState();
}

class _RequestFormScreenState extends State<RequestFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _message = TextEditingController();
  bool _saving = false;

  @override
  void dispose() {
    _name.dispose(); _email.dispose(); _phone.dispose(); _message.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final pet = state.petById(widget.petId);
    if (pet == null) return Scaffold(appBar: AppBar(), body: const Center(child: Text('Pet not found')));
    // prefill from adopter profile
    final adopter = state.adopter;
    if (_name.text.isEmpty && adopter.fullName.isNotEmpty) _name.text = adopter.fullName;
    if (_email.text.isEmpty && adopter.email.isNotEmpty) _email.text = adopter.email;
    if (_phone.text.isEmpty && adopter.phone.isNotEmpty) _phone.text = adopter.phone;

    return Scaffold(
      appBar: AppBar(title: Text('Adopt ${pet.name}')),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Text('Adoption request', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 6),
              Text('Tell ${pet.shelterName} a bit about yourself. They will review your request.'),
              const SizedBox(height: 18),
              Form(
                key: _formKey,
                child: Column(children: [
                  TextFormField(controller: _name, decoration: const InputDecoration(labelText: 'Full name'), validator: _req),
                  const SizedBox(height: 12),
                  TextFormField(controller: _email, decoration: const InputDecoration(labelText: 'Email'), keyboardType: TextInputType.emailAddress, validator: _emailValidator),
                  const SizedBox(height: 12),
                  TextFormField(controller: _phone, decoration: const InputDecoration(labelText: 'Phone'), keyboardType: TextInputType.phone, validator: _req),
                  const SizedBox(height: 12),
                  TextFormField(controller: _message, decoration: const InputDecoration(labelText: 'Why do you want to adopt?'), minLines: 3, maxLines: 5, validator: _req),
                  const SizedBox(height: 20),
                  SizedBox(width: double.infinity, child: FilledButton.icon(
                    onPressed: _saving ? null : () => _submit(context, pet),
                    icon: _saving ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2)) : const Icon(Icons.send),
                    label: const Text('Submit request'),
                  )),
                ]),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String? _req(String? v) => (v == null || v.trim().isEmpty) ? 'This field is required' : null;
  String? _emailValidator(String? v) {
    if (v == null || v.trim().isEmpty) return 'Email is required';
    if (!v.contains('@') || !v.contains('.')) return 'Enter a valid email';
    return null;
  }

  Future<void> _submit(BuildContext context, Pet pet) async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    final state = AppStateScope.of(context);
    await state.saveAdopter(state.adopter.copyWith(fullName: _name.text.trim(), email: _email.text.trim(), phone: _phone.text.trim()));
    await state.submitRequest(pet: pet, name: _name.text, email: _email.text, phone: _phone.text, message: _message.text);
    if (!mounted) return;
    setState(() => _saving = false);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Adoption request sent for !')));
    Navigator.of(context).pop();
  }
}






