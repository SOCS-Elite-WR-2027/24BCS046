import 'package:material_ui/material_ui.dart';

import '../app.dart';
import '../models/pet.dart';
import '../widgets/category_card.dart';
import '../widgets/pet_card.dart';
import '../widgets/section_header.dart';
import 'pet_detail_screen.dart';

/// Home menu: welcome banner, categories, and featured rescued pets.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, this.onBrowsePets});

  final void Function({PetSpecies? species})? onBrowsePets;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final state = AppStateScope.of(context);
    final featured = state.featuredPets;
    final dogs = state.dogs.where((p) => p.status == PetStatus.available).length;
    final cats = state.cats.where((p) => p.status == PetStatus.available).length;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      children: <Widget>[
        _WelcomeBanner(onBrowse: () => onBrowsePets?.call()),
        const SizedBox(height: 24),
        SectionHeader(
          title: 'Browse by category',
          subtitle: 'Start with the kind of companion you are looking for.',
        ),
        const SizedBox(height: 14),
        LayoutBuilder(
          builder: (context, constraints) {
            final wide = constraints.maxWidth >= 560;
            final cards = <Widget>[
              CategoryCard(
                title: 'Dogs',
                subtitle: '$dogs friendly dogs waiting for a home',
                icon: Icons.pets,
                color: scheme.primaryContainer,
                iconColor: scheme.onPrimaryContainer,
                onTap: () => onBrowsePets?.call(species: PetSpecies.dog),
              ),
              CategoryCard(
                title: 'Cats',
                subtitle: '$cats lovely cats ready to cuddle',
                icon: Icons.pets_outlined,
                color: scheme.tertiaryContainer,
                iconColor: scheme.onTertiaryContainer,
                onTap: () => onBrowsePets?.call(species: PetSpecies.cat),
              ),
            ];
            if (wide) {
              return Row(
                children: <Widget>[
                  Expanded(child: cards[0]),
                  const SizedBox(width: 14),
                  Expanded(child: cards[1]),
                ],
              );
            }
            return Column(
              children: <Widget>[
                cards[0],
                const SizedBox(height: 12),
                cards[1],
              ],
            );
          },
        ),
        const SizedBox(height: 28),
        SectionHeader(
          title: 'Featured pets',
          subtitle: 'Rescued friends who are ready to meet you.',
          action: TextButton.icon(
            onPressed: () => onBrowsePets?.call(),
            icon: const Icon(Icons.arrow_forward_rounded),
            label: const Text('See all'),
          ),
        ),
        const SizedBox(height: 14),
        LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final crossAxisCount = width >= 860
                ? 4
                : width >= 620
                    ? 3
                    : 2;
            final ratio = width < 420 ? 0.72 : 0.78;
            return GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: featured.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: ratio,
              ),
              itemBuilder: (context, index) {
                final pet = featured[index];
                return PetCard(
                  pet: pet,
                  favorite: state.isFavorite(pet.id),
                  onFavorite: () => state.toggleFavorite(pet.id),
                  onTap: () => _openPet(context, pet),
                  onAdopt: () => _openPet(context, pet, openAdopt: true),
                );
              },
            );
          },
        ),
        const SizedBox(height: 24),
        Card(
          color: scheme.secondaryContainer.withValues(alpha: 0.55),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Icon(Icons.volunteer_activism, color: scheme.secondary),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Adopting a pet gives a rescued animal a safe, loving forever home. '
                    'Every small act of kindness changes a life.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: scheme.onSecondaryContainer,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _openPet(BuildContext context, Pet pet, {bool openAdopt = false}) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => PetDetailScreen(petId: pet.id, openRequest: openAdopt),
      ),
    );
  }
}

class _WelcomeBanner extends StatelessWidget {
  const _WelcomeBanner({required this.onBrowse});

  final VoidCallback onBrowse;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: <Color>[
            scheme.primaryContainer,
            scheme.surfaceContainerLowest,
            scheme.tertiaryContainer.withValues(alpha: 0.75),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: scheme.primary.withValues(alpha: 0.08)),
      ),
      padding: const EdgeInsets.all(24),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final wide = constraints.maxWidth >= 620;
          final text = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: scheme.surface.withValues(alpha: 0.75),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Icon(Icons.favorite, size: 16, color: scheme.primary),
                    const SizedBox(width: 8),
                    Text(
                      'Welcome to FurryFriends',
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: scheme.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Text(
                'Find Your Forever Friend',
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w900,
                  height: 1.1,
                  color: scheme.onSurface,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Every rescued pet deserves a safe, loving home. '
                'Browse adorable dogs and cats, meet their stories, and take the first step toward adoption today.',
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: scheme.onSurfaceVariant,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 20),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: <Widget>[
                  FilledButton.icon(
                    onPressed: onBrowse,
                    icon: const Icon(Icons.pets),
                    label: const Text('Browse pets'),
                  ),
                  OutlinedButton.icon(
                    onPressed: onBrowse,
                    icon: const Icon(Icons.favorite_border),
                    label: const Text('Meet rescued friends'),
                  ),
                ],
              ),
            ],
          );

          final art = Container(
            height: wide ? 220 : 170,
            decoration: BoxDecoration(
              color: scheme.surface.withValues(alpha: 0.55),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Center(
              child: Wrap(
                alignment: WrapAlignment.center,
                spacing: 16,
                runSpacing: 16,
                children: <Widget>[
                  _PetBadge(emoji: '🐶', label: 'Dogs', color: scheme.primaryContainer),
                  _PetBadge(emoji: '🐱', label: 'Cats', color: scheme.tertiaryContainer),
                  _PetBadge(emoji: '🏡', label: 'Forever homes', color: scheme.secondaryContainer),
                ],
              ),
            ),
          );

          if (wide) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                Expanded(flex: 6, child: text),
                const SizedBox(width: 20),
                Expanded(flex: 4, child: art),
              ],
            );
          }
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[text, const SizedBox(height: 20), art],
          );
        },
      ),
    );
  }
}

class _PetBadge extends StatelessWidget {
  const _PetBadge({required this.emoji, required this.label, required this.color});

  final String emoji;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: 112,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Text(emoji, style: const TextStyle(fontSize: 34)),
          const SizedBox(height: 8),
          Text(
            label,
            textAlign: TextAlign.center,
            style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

