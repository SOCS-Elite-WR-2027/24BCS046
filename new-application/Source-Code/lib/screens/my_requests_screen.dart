import "package:flutter/material.dart";

import "../app.dart";
import "../models/adoption_request.dart";

class MyRequestsScreen extends StatelessWidget {
  const MyRequestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final requests = state.requests;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text("My Requests")),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: requests.isEmpty
              ? Center(child: Padding(padding: const EdgeInsets.all(24), child: Column(mainAxisSize: MainAxisSize.min, children: [
                  Icon(Icons.inbox_outlined, size: 56, color: scheme.primary),
                  const SizedBox(height: 12),
                  Text("No adoption requests yet", style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 6),
                  Text("When you submit a request, you can track its status here.", textAlign: TextAlign.center, style: theme.textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant)),
                ])))
              : ListView.separated(
                  padding: const EdgeInsets.all(20),
                  itemCount: requests.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (context, i) {
                    final r = requests[i];
                    final date = DateTime.tryParse(r.createdAtIso);
                    final when = date == null ? '' : '${date.day}/${date.month}/${date.year} ${date.hour.toString().padLeft(2,'0')}:${date.minute.toString().padLeft(2,'0')}';
                    return Card(child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      leading: CircleAvatar(backgroundColor: scheme.primaryContainer, child: Icon(Icons.pets, color: scheme.onPrimaryContainer)),
                      title: Text(r.petName, style: const TextStyle(fontWeight: FontWeight.w700)),
                      subtitle: Text('${r.adopterName} • $when\n${r.message}', maxLines: 2, overflow: TextOverflow.ellipsis),
                      isThreeLine: true,
                      trailing: _StatusChip(status: r.status),
                    ));
                  },
                ),
        ),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.status});
  final RequestStatus status;
  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final (bg, fg, icon) = switch (status) {
      RequestStatus.pending => (scheme.tertiaryContainer, scheme.onTertiaryContainer, Icons.schedule),
      RequestStatus.approved => (scheme.primaryContainer, scheme.onPrimaryContainer, Icons.check_circle),
      RequestStatus.rejected => (scheme.errorContainer, scheme.onErrorContainer, Icons.cancel),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(999)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [Icon(icon, size: 16, color: fg), const SizedBox(width: 4), Text(status.label, style: TextStyle(color: fg, fontWeight: FontWeight.w700, fontSize: 12))]),
    );
  }
}
