import 'package:flutter/material.dart';
import '../main_screen.dart';
import 'application_helper.dart';

class OrgInfoScreen extends StatefulWidget {
  const OrgInfoScreen({super.key});

  @override
  State<OrgInfoScreen> createState() => _OrgInfoScreenState();
}

class _OrgInfoScreenState extends State<OrgInfoScreen> {
  int? _selectedIndex;

  static const _organizations = [
    _OrgInfo(
      name: 'Ashyq Jurek',
      description:
          'Волонтёрское движение, помогающее детям-сиротам и малообеспеченным семьям Алматы.',
      details: [
        'Благотворительные акции и праздники для детей',
        'Сбор и передача вещей нуждающимся',
        'Социальная поддержка семей',
      ],
      benefit:
          'Вы сможете напрямую помогать людям и видеть результат своих добрых дел',
      icon: Icons.favorite_rounded,
      color: Color(0xFFE88DA0),
    ),
    _OrgInfo(
      name: 'Jas Volunteers',
      description:
          'Молодёжная волонтёрская организация, объединяющая студентов и активных жителей Алматы.',
      details: [
        'Экологические акции и субботники',
        'Образовательные проекты для молодёжи',
        'Городские инициативы и мероприятия',
      ],
      benefit:
          'Идеально для студентов — новые знакомства, опыт и участие в ярких проектах',
      icon: Icons.eco_rounded,
      color: Color(0xFF66BB6A),
    ),
    _OrgInfo(
      name: 'Zharyq Volunteers',
      description:
          'Организация, помогающая пожилым людям и людям с особыми потребностями.',
      details: [
        'Визиты и помощь пожилым людям',
        'Мастер-классы и организация досуга',
        'Социальные проекты поддержки',
      ],
      benefit:
          'Получите ценный жизненный опыт и подарите людям тепло и внимание',
      icon: Icons.light_mode_rounded,
      color: Color(0xFFEDA959),
    ),
  ];

  void _onApply(int index) async {
    setState(() {
      _selectedIndex = index;
    });
    await showApplicationSentDialog(context);
    if (mounted) {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const MainScreen()),
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 32, 24, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Познакомьтесь\nс организациями',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        height: 1.3,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Подайте заявку в организацию, которая вам ближе всего',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 10),
                      decoration: BoxDecoration(
                        color:
                            theme.colorScheme.primaryContainer.withOpacity(0.4),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.info_outline_rounded,
                            size: 16,
                            color: theme.colorScheme.primary,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Вы можете выбрать только одну организацию',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.primary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 20)),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: _OrgInfoCard(
                        org: _organizations[index],
                        isSelected: _selectedIndex == index,
                        isDisabled: _selectedIndex != null && _selectedIndex != index,
                        onApply: () => _onApply(index),
                      ),
                    );
                  },
                  childCount: _organizations.length,
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 8, 24, 40),
                child: SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.of(context).pushAndRemoveUntil(
                        MaterialPageRoute(builder: (_) => const MainScreen()),
                        (route) => false,
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: theme.colorScheme.onSurfaceVariant,
                      side: BorderSide(
                        color:
                            theme.colorScheme.outlineVariant.withOpacity(0.3),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text(
                      'Пропустить',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OrgInfo {
  final String name;
  final String description;
  final List<String> details;
  final String benefit;
  final IconData icon;
  final Color color;

  const _OrgInfo({
    required this.name,
    required this.description,
    required this.details,
    required this.benefit,
    required this.icon,
    required this.color,
  });
}

class _OrgInfoCard extends StatelessWidget {
  final _OrgInfo org;
  final bool isSelected;
  final bool isDisabled;
  final VoidCallback onApply;

  const _OrgInfoCard({
    required this.org,
    required this.isSelected,
    required this.isDisabled,
    required this.onApply,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 200),
      opacity: isDisabled ? 0.45 : 1.0,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: org.color.withOpacity(0.15),
          ),
          boxShadow: [
            BoxShadow(
              color: org.color.withOpacity(0.06),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Шапка
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: org.color.withOpacity(0.06),
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(20),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: org.color.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(org.icon, color: org.color, size: 26),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          org.name,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          org.description,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                            height: 1.3,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // Направления
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 16, 18, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Направления:',
                    style: theme.textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ...org.details.map(
                    (detail) => Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            margin: const EdgeInsets.only(top: 6),
                            width: 6,
                            height: 6,
                            decoration: BoxDecoration(
                              color: org.color,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              detail,
                              style: theme.textTheme.bodySmall?.copyWith(
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Польза
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 10, 18, 0),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: org.color.withOpacity(0.06),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Icon(Icons.star_rounded, size: 18, color: org.color),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        org.benefit,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: org.color.withOpacity(0.9),
                          fontWeight: FontWeight.w500,
                          height: 1.3,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Кнопка
            Padding(
              padding: const EdgeInsets.all(18),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: isDisabled ? null : onApply,
                  icon: const Icon(Icons.send_rounded, size: 18),
                  label: const Text(
                    'Подать заявку',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  style: FilledButton.styleFrom(
                    backgroundColor: org.color,
                    foregroundColor: Colors.white,
                    disabledBackgroundColor: Colors.grey.shade200,
                    disabledForegroundColor: Colors.grey.shade400,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
