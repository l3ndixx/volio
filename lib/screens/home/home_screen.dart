import 'package:flutter/material.dart';
import '../../data/mock_data.dart';
import '../../widgets/event_card.dart';
import '../../widgets/section_header.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const _interests = [
    _InterestData(
      icon: Icons.eco_rounded,
      label: 'Экология',
      color: Color(0xFF66BB6A),
    ),
    _InterestData(
      icon: Icons.pets_rounded,
      label: 'Животные',
      color: Color(0xFFEDA959),
    ),
    _InterestData(
      icon: Icons.favorite_rounded,
      label: 'Помощь людям',
      color: Color(0xFFE88DA0),
    ),
    _InterestData(
      icon: Icons.school_rounded,
      label: 'Образование',
      color: Color(0xFF5C9CE6),
    ),
    _InterestData(
      icon: Icons.landscape_rounded,
      label: 'На природе',
      color: Color(0xFF5AAFA8),
    ),
    _InterestData(
      icon: Icons.computer_rounded,
      label: 'Технологии',
      color: Color(0xFF9E8FD8),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // Приветствие
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 8),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Привет, ${MockData.currentUser.name}!',
                            style: theme.textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Найди своё следующее доброе дело',
                            style: theme.textTheme.bodyLarge?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    CircleAvatar(
                      radius: 26,
                      backgroundColor: theme.colorScheme.primaryContainer,
                      child: Text(
                        MockData.currentUser.name[0],
                        style: TextStyle(
                          color: theme.colorScheme.primary,
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Поиск
            SliverToBoxAdapter(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Поиск событий...',
                    hintStyle: TextStyle(
                      color: theme.colorScheme.onSurfaceVariant
                          .withOpacity(0.6),
                    ),
                    prefixIcon: Icon(
                      Icons.search,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(
                        color: theme.colorScheme.outlineVariant
                            .withOpacity(0.2),
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(
                        color: theme.colorScheme.outlineVariant
                            .withOpacity(0.2),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(
                        color: theme.colorScheme.primary.withOpacity(0.4),
                      ),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 16),
                  ),
                ),
              ),
            ),
            // Мои интересы
            SliverToBoxAdapter(
              child: SectionHeader(
                title: 'Мои интересы',
                onSeeAll: () {},
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: _interests.map((interest) {
                    return _InterestChip(interest: interest);
                  }).toList(),
                ),
              ),
            ),
            // Ближайшие события
            const SliverToBoxAdapter(child: SizedBox(height: 8)),
            SliverToBoxAdapter(
              child: SectionHeader(
                title: 'Ближайшие события',
                onSeeAll: () {},
              ),
            ),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 270,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: MockData.events.length > 4
                      ? 4
                      : MockData.events.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 16),
                      child: SizedBox(
                        width: 280,
                        child: EventCard(event: MockData.events[index]),
                      ),
                    );
                  },
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 20)),
          ],
        ),
      ),
    );
  }
}

class _InterestData {
  final IconData icon;
  final String label;
  final Color color;

  const _InterestData({
    required this.icon,
    required this.label,
    required this.color,
  });
}

class _InterestChip extends StatefulWidget {
  final _InterestData interest;

  const _InterestChip({required this.interest});

  @override
  State<_InterestChip> createState() => _InterestChipState();
}

class _InterestChipState extends State<_InterestChip> {
  bool _selected = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = widget.interest.color;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selected = !_selected;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: _selected ? color.withOpacity(0.12) : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: _selected ? color.withOpacity(0.4) : theme.colorScheme.outlineVariant.withOpacity(0.2),
            width: _selected ? 1.5 : 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              widget.interest.icon,
              size: 18,
              color: _selected ? color : theme.colorScheme.onSurfaceVariant,
            ),
            const SizedBox(width: 8),
            Text(
              widget.interest.label,
              style: theme.textTheme.bodySmall?.copyWith(
                fontWeight: _selected ? FontWeight.w600 : FontWeight.w500,
                color: _selected ? color : theme.colorScheme.onSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
