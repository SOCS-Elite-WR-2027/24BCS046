import "package:flutter/material.dart";

import "../app.dart";
import "../models/adoption_request.dart";

class AdminScreen extends StatelessWidget {
  const AdminScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final requests = state.requests;

    return Scaffold(
      appBar: AppBar(title: const Text('Admin Dashboard')),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1000),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Text('Overview', style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 4),
              Text('Manage adoption requests from local shelters (demo).', style: theme.textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant)),
              const SizedBox(height: 16),
              Wrap(spacing: 12, runSpacing: 12, children: [
                _StatCard(label: 'Available pets', value: '${state.availableCount}', icon: Icons.pets, color: scheme.primaryContainer),
                _StatCard(label: 'Pending requests', value: '${state.pendingCount}', icon: Icons.schedule, color: scheme.tertiaryContainer),
                _StatCard(label: 'Approved', value: '${state.approvedCount}', icon: Icons.check_circle_outline, color: scheme.secondaryContainer),
                _StatCard(label: 'Total requests', value: '${requests.length}', icon: Icons.assignment_outlined, color: scheme.surfaceContainerHighest),
              ]),
              const SizedBox(height: 22),
              Text('Adoption requests', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 10),
              if (requests.isEmpty)
                Card(child: Padding(padding: const EdgeInsets.all(24), child: Text('No requests yet.', style: theme.textTheme.bodyMedium)))
              else
                ...requests.map((r) => Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Row(children: [
                        Expanded(child: Text(r.petName, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800))),
                        _Status(status: r.status),
                      ]),
                      const SizedBox(height: 6),
                      Text('${r.adopterName} • ${r.adopterEmail} • ${r.adopterPhone}', style: theme.textTheme.bodyMedium),
                      const SizedBox(height: 6),
                      Text(r.message, style: theme.textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant)),
                      const SizedBox(height: 10),
                      Row(children: [
                        Text(_fmt(r.createdAtIso), style: theme.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant)),
                        const Spacer(),
                        TextButton.icon(onPressed: r.status == RequestStatus.rejected ? null : () => state.updateRequestStatus(r, RequestStatus.rejected), icon: const Icon(Icons.close), label: const Text('Reject')),
                        const SizedBox(width: 8),
                        FilledButton.icon(onPressed: r.status == RequestStatus.approved ? null : () => state.updateRequestStatus(r, RequestStatus.approved), icon: const Icon(Icons.check), label: const Text('Approve')),
                      ]),
                    ]),
                  ),
                )),
            ],
          ),
        ),
      ),
    );
  }

  static String _fmt(String iso) {
    final d = DateTime.tryParse(iso);
    if (d == null) return iso;
    return '${d.day}/${d.month}/${d.year} ${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.label, required this.value, required this.icon, required this.color});
  final String label; final String value; final IconData icon; final Color color;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SizedBox(width: 220, child: Card(color: color, child: Padding(padding: const EdgeInsets.all(16), child: Row(children: [
      Icon(icon, size: 28),
      const SizedBox(width: 12),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(value, style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900)),
        Text(label),
      ])),
    ]))));
  }
}

class _Status extends StatelessWidget {
  const _Status({required this.status});
  final RequestStatus status;
  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final (bg, fg) = switch (status) {
      RequestStatus.pending => (scheme.tertiaryContainer, scheme.onTertiaryContainer),
      RequestStatus.approved => (scheme.primaryContainer, scheme.onPrimaryContainer),
      RequestStatus.rejected => (scheme.errorContainer, scheme.onErrorContainer),
    };
    return Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6), decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(999)), child: Text(status.label, style: TextStyle(color: fg, fontWeight: FontWeight.w700)));
  }
}
