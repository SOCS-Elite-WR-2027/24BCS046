import 'package:material_ui/material_ui.dart';

import '../models/pet.dart';
import 'pet_avatar.dart';

class PetCard extends StatelessWidget {
  const PetCard({super.key, required this.pet, required this.favorite, required this.onFavorite, required this.onTap, required this.onAdopt});
  final Pet pet;
  final bool favorite;
  final VoidCallback onFavorite;
  final VoidCallback onTap;
  final VoidCallback onAdopt;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final canAdopt = pet.status == PetStatus.available;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(
            child: Stack(fit: StackFit.expand, children: [
              Hero(tag: 'pet-${pet.id}', child: PetAvatar(pet: pet)),
              Positioned(top: 8, left: 8, child: _Badge(text: pet.status.label, color: canAdopt ? scheme.primaryContainer : scheme.surfaceContainerHighest, fg: canAdopt ? scheme.onPrimaryContainer : scheme.onSurfaceVariant)),
              Positioned(top: 4, right: 4, child: IconButton.filledTonal(onPressed: onFavorite, icon: Icon(favorite ? Icons.favorite : Icons.favorite_border, color: favorite ? scheme.error : null))),
            ]),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(pet.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 2),
              Text('${pet.breed} • ${pet.ageLabel}', maxLines: 1, overflow: TextOverflow.ellipsis, style: theme.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant)),
              const SizedBox(height: 4),
              Text('${pet.gender} • ${pet.size.label}', maxLines: 1, overflow: TextOverflow.ellipsis, style: theme.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant)),
              const SizedBox(height: 10),
              SizedBox(width: double.infinity, child: FilledButton.tonal(onPressed: canAdopt ? onAdopt : onTap, child: Text(canAdopt ? 'Adopt Now' : 'View'))),
            ]),
          ),
        ]),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({required this.text, required this.color, required this.fg});
  final String text; final Color color; final Color fg;
  @override
  Widget build(BuildContext context) {
    return Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6), decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(999)), child: Text(text, style: TextStyle(color: fg, fontSize: 11, fontWeight: FontWeight.w700)));
  }
}
