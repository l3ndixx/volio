import 'package:flutter/material.dart';
import '../main_screen.dart';
import 'application_helper.dart';

class OrgSelectionScreen extends StatefulWidget {
  const OrgSelectionScreen({super.key});

  @override
  State<OrgSelectionScreen> createState() => _OrgSelectionScreenState();
}

class _OrgSelectionScreenState extends State<OrgSelectionScreen> {
  int? _selectedIndex;

  static const _organizations = [
    _OrgData(
      id: 'ashyq_jurek02',
      name: 'Ashyq Jurek',
      description:
          'Волонтёрское движение, помогающее детям-сиротам и малообеспеченным семьям Алматы. Организуем благотворительные акции и праздники.',
      icon: Icons.favorite_rounded,
      color: Color(0xFFE88DA0),
    ),
    _OrgData(
      id: 'jas_volunteers',
      name: 'Jas Volunteers',
      description:
          'Молодёжная волонтёрская организация. Экология, образование и городские проекты — работаем над тем, что важно для молодёжи Алматы.',
      icon: Icons.eco_rounded,
      color: Color(0xFF66BB6A),
    ),
    _OrgData(
      id: 'zharyq_volunteers',
      name: 'Zharyq Volunteers',
      description:
          'Помогаем пожилым людям и людям с особыми потребностями. Проводим мастер-классы, организуем досуг и поддерживаем социальные проекты.',
      icon: Icons.light_mode_rounded,
      color: Color(0xFFEDA959),
    ),
  ];

  void _onSubmit() async {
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
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 32),
              Text(
                'Выберите организацию',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'В какой организации вы состоите?',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: theme.colorScheme.primaryContainer.withOpacity(0.4),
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
              const SizedBox(height: 28),
              Expanded(
                child: ListView.separated(
                  itemCount: _organizations.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 14),
                  itemBuilder: (context, index) {
                    final org = _organizations[index];
                    final isSelected = _selectedIndex == index;
                    return _OrgCard(
                      org: org,
                      isSelected: isSelected,
                      onTap: () {
                        setState(() {
                          _selectedIndex = index;
                        });
                      },
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: AnimatedOpacity(
                  opacity: _selectedIndex != null ? 1.0 : 0.4,
                  duration: const Duration(milliseconds: 200),
                  child: FilledButton.icon(
                    onPressed: _selectedIndex != null ? _onSubmit : null,
                    icon: const Icon(Icons.send_rounded, size: 18),
                    label: const Text(
                      'Подать заявку',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

class _OrgData {
  final String id;
  final String name;
  final String description;
  final IconData icon;
  final Color color;

  const _OrgData({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    required this.color,
  });
}

class _OrgCard extends StatelessWidget {
  final _OrgData org;
  final bool isSelected;
  final VoidCallback onTap;

  const _OrgCard({
    required this.org,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeInOut,
      decoration: BoxDecoration(
        color: isSelected ? org.color.withOpacity(0.06) : Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isSelected
              ? org.color.withOpacity(0.5)
              : theme.colorScheme.outlineVariant.withOpacity(0.2),
          width: isSelected ? 2 : 1,
        ),
        boxShadow: isSelected
            ? [
                BoxShadow(
                  color: org.color.withOpacity(0.1),
                  blurRadius: 16,
                  offset: const Offset(0, 4),
                ),
              ]
            : [],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(18),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                Container(
                  width: 58,
                  height: 58,
                  decoration: BoxDecoration(
                    color: org.color.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(org.icon, color: org.color, size: 28),
                ),
                const SizedBox(width: 16),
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
                      const SizedBox(height: 6),
                      Text(
                        org.description,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                          height: 1.4,
                        ),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isSelected
                          ? org.color
                          : theme.colorScheme.outlineVariant,
                      width: isSelected ? 2 : 1.5,
                    ),
                    color: isSelected ? org.color : Colors.transparent,
                  ),
                  child: isSelected
                      ? const Icon(Icons.check, size: 16, color: Colors.white)
                      : null,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
