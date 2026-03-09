import 'package:flutter/material.dart';
import '../main_screen.dart';
import 'org_detail_screen.dart';

class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  static const _benefits = [
    _BenefitData(
      icon: Icons.people_rounded,
      title: 'Новые знакомства',
      description: 'Познакомьтесь с единомышленниками и найдите друзей',
      color: Color(0xFF5AAFA8),
    ),
    _BenefitData(
      icon: Icons.trending_up_rounded,
      title: 'Полезный опыт',
      description: 'Развивайте навыки, которые пригодятся в карьере',
      color: Color(0xFF5C9CE6),
    ),
    _BenefitData(
      icon: Icons.favorite_rounded,
      title: 'Помощь обществу',
      description: 'Делайте город лучше вместе с другими волонтёрами',
      color: Color(0xFFE88DA0),
    ),
    _BenefitData(
      icon: Icons.emoji_events_rounded,
      title: 'Развитие навыков',
      description: 'Лидерство, командная работа, организация мероприятий',
      color: Color(0xFFEDA959),
    ),
    _BenefitData(
      icon: Icons.location_city_rounded,
      title: 'Городские проекты',
      description: 'Участвуйте в экологических акциях и социальных инициативах',
      color: Color(0xFF9E8FD8),
    ),
  ];

  static const _organizations = [
    OrgDetailData(
      name: 'Ashyq Jurek',
      description:
          'Помощь детям-сиротам и малообеспеченным семьям. Благотворительные акции и праздники для детей.',
      mission:
          'Мы верим, что каждый ребёнок заслуживает тепла и заботы. Наша миссия — создать сеть поддержки для детей-сирот и семей, оказавшихся в сложной ситуации, через регулярные благотворительные акции, праздники и адресную помощь.',
      activities: [
        'Организация благотворительных акций и праздников для детей',
        'Сбор и распределение одежды, игрушек и школьных принадлежностей',
        'Адресная помощь малообеспеченным семьям',
        'Менторство и наставничество для подростков из детских домов',
      ],
      icon: Icons.favorite_rounded,
      color: Color(0xFFE88DA0),
    ),
    OrgDetailData(
      name: 'Jas Volunteers',
      description:
          'Молодёжное движение: экология, образование и городские проекты для студентов.',
      mission:
          'Объединяем молодёжь Алматы для создания позитивных перемен. Мы даём студентам платформу для реализации идей, развития лидерских качеств и участия в проектах, которые делают город лучше.',
      activities: [
        'Экологические субботники и озеленение районов города',
        'Образовательные мастер-классы и воркшопы для молодёжи',
        'Городские инициативы по благоустройству общественных пространств',
        'Культурные и спортивные мероприятия для студентов',
      ],
      icon: Icons.eco_rounded,
      color: Color(0xFF66BB6A),
    ),
    OrgDetailData(
      name: 'Zharyq Volunteers',
      description:
          'Поддержка пожилых людей и людей с особыми потребностями. Мастер-классы и досуг.',
      mission:
          'Наша цель — чтобы каждый пожилой человек чувствовал внимание и заботу. Мы организуем регулярные визиты, творческие мастер-классы и помощь в быту, создавая мост между поколениями.',
      activities: [
        'Регулярные визиты к одиноким пожилым людям',
        'Творческие мастер-классы и организация культурного досуга',
        'Помощь в бытовых вопросах и сопровождение к врачу',
        'Социальные проекты по инклюзии людей с особыми потребностями',
      ],
      icon: Icons.light_mode_rounded,
      color: Color(0xFFEDA959),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // Заголовок
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 32, 24, 0),
                child: Column(
                  children: [
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primaryContainer
                            .withOpacity(0.5),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.volunteer_activism_rounded,
                        size: 40,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Что такое волонтёрство?',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Волонтёрство — это добровольная помощь людям, животным и городу. В Алматы десятки организаций, где вы можете проявить себя и сделать мир лучше.',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Преимущества
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 32, 24, 16),
                child: Text(
                  'Почему стоит попробовать?',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 168,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  itemCount: _benefits.length,
                  itemBuilder: (context, index) {
                    final benefit = _benefits[index];
                    return Container(
                      width: 160,
                      margin: const EdgeInsets.only(right: 12),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: benefit.color.withOpacity(0.15),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 38,
                            height: 38,
                            decoration: BoxDecoration(
                              color: benefit.color.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(11),
                            ),
                            child: Icon(
                              benefit.icon,
                              size: 20,
                              color: benefit.color,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            benefit.title,
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Flexible(
                            child: Text(
                              benefit.description,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                                fontSize: 11,
                                height: 1.3,
                              ),
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
            // Витрина организаций
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 28, 24, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'С чего начать?',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Узнайте больше об организациях Алматы',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final org = _organizations[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _OrgRecommendationCard(org: org),
                    );
                  },
                  childCount: _organizations.length,
                ),
              ),
            ),
            // Кнопка продолжить
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 40),
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () {
                      Navigator.of(context).pushAndRemoveUntil(
                        MaterialPageRoute(builder: (_) => const MainScreen()),
                        (route) => false,
                      );
                    },
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text(
                      'Продолжить',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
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

class _BenefitData {
  final IconData icon;
  final String title;
  final String description;
  final Color color;

  const _BenefitData({
    required this.icon,
    required this.title,
    required this.description,
    required this.color,
  });
}

class _OrgRecommendationCard extends StatelessWidget {
  final OrgDetailData org;

  const _OrgRecommendationCard({required this.org});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: theme.colorScheme.outlineVariant.withOpacity(0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: org.color.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(org.icon, color: org.color, size: 24),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      org.name,
                      style: theme.textTheme.titleSmall?.copyWith(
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
          const SizedBox(height: 14),
          Align(
            alignment: Alignment.centerRight,
            child: FilledButton.tonal(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => OrgDetailScreen(org: org),
                  ),
                );
              },
              style: FilledButton.styleFrom(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Узнать больше',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
