import 'package:material_ui/material_ui.dart';

import '../models/pet.dart';

/// Displays a pet photo with a friendly fallback.
class PetAvatar extends StatelessWidget {
  const PetAvatar({
    super.key,
    required this.pet,
    this.borderRadius = BorderRadius.zero,
    this.fit = BoxFit.cover,
  });

  final Pet pet;
  final BorderRadius borderRadius;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final bg = pet.species == PetSpecies.dog
        ? scheme.primaryContainer
        : scheme.tertiaryContainer;
    final fg = pet.species == PetSpecies.dog
        ? scheme.onPrimaryContainer
        : scheme.onTertiaryContainer;

    Widget fallback() {
      return Container(
        color: bg,
        alignment: Alignment.center,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(pet.species.emoji, style: const TextStyle(fontSize: 40)),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                pet.breed,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: fg, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      );
    }

    return ClipRRect(
      borderRadius: borderRadius,
      child: ColoredBox(
        color: bg,
        child: Image.network(
          pet.photoUrl,
          fit: fit,
          width: double.infinity,
          height: double.infinity,
          loadingBuilder: (context, child, progress) {
            if (progress == null) return child;
            return fallback();
          },
          errorBuilder: (context, error, stackTrace) => fallback(),
        ),
      ),
    );
  }
}
