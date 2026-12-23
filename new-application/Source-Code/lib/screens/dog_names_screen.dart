import "package:flutter/material.dart";

import "../data/dog_names.dart";

class DogNamesScreen extends StatefulWidget {
  const DogNamesScreen({super.key});
  @override
  State<DogNamesScreen> createState() => _DogNamesScreenState();
}

class _DogNamesScreenState extends State<DogNamesScreen> {
  String _query = '';
  final _controller = TextEditingController();
  @override
  void dispose() { _controller.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final filtered = dogNames.where((n) => n.toLowerCase().contains(_query.toLowerCase().trim())).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Dog Names')),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Text('Find the perfect dog name', style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 6),
              Text('Search from our list of popular dog names.', style: theme.textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant)),
              const SizedBox(height: 14),
              TextField(
                controller: _controller,
                onChanged: (v) => setState(() => _query = v),
                decoration: InputDecoration(
                  hintText: 'Search dog names...',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: _query.isEmpty ? null : IconButton(icon: const Icon(Icons.clear), onPressed: () { _controller.clear(); setState(() => _query = ''); }),
                ),
              ),
              const SizedBox(height: 12),
              Text('${filtered.length} names', style: theme.textTheme.labelLarge?.copyWith(color: scheme.onSurfaceVariant)),
              const SizedBox(height: 8),
              if (filtered.isEmpty)
                Card(child: Padding(padding: const EdgeInsets.all(24), child: Text('No names match "$_query".', textAlign: TextAlign.center)))
              else
                ...filtered.map((name) => Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: CircleAvatar(backgroundColor: scheme.primaryContainer, child: Text(name.characters.first, style: TextStyle(color: scheme.onPrimaryContainer, fontWeight: FontWeight.w700))),
                    title: Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
                    trailing: const Icon(Icons.pets, size: 18),
                  ),
                )),
            ],
          ),
        ),
      ),
    );
  }
}
