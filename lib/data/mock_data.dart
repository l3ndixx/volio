import '../models/organization.dart';
import '../models/event.dart';
import '../models/group.dart';
import '../models/user_profile.dart';

class MockData {
  static final List<Organization> organizations = [
    const Organization(
      id: '1',
      name: 'Almaty Volunteers Hub',
      description:
          'Центральная платформа, объединяющая волонтёров Алматы. Координируем крупные проекты и сезонные акции для города.',
      mission:
          'Создать сильное волонтёрское сообщество в Алматы, соединяя неравнодушных людей с важными проектами.',
      imageUrl: 'https://picsum.photos/seed/org1/400/200',
      contactEmail: 'info@almatyvolunteers.kz',
      contactPhone: '+7 (727) 123-45-67',
      membersCount: 1250,
      tags: ['Сообщество', 'Координация'],
    ),
    const Organization(
      id: '2',
      name: 'Зелёный Алматы',
      description:
          'Экологическая организация: озеленение, субботники в парках и экологическое просвещение жителей города.',
      mission:
          'Сделать Алматы самым зелёным городом Центральной Азии через совместные экологические действия.',
      imageUrl: 'https://picsum.photos/seed/org2/400/200',
      contactEmail: 'hello@greenalmaty.kz',
      contactPhone: '+7 (727) 234-56-78',
      membersCount: 830,
      tags: ['Экология', 'Природа'],
    ),
    const Organization(
      id: '3',
      name: 'Добрые руки KZ',
      description:
          'Помощь пожилым людям, людям с инвалидностью и малообеспеченным семьям в Алматинской области.',
      mission: 'Чтобы каждый в Алматы чувствовал поддержку и заботу.',
      imageUrl: 'https://picsum.photos/seed/org3/400/200',
      contactEmail: 'support@helpinghands.kz',
      contactPhone: '+7 (727) 345-67-89',
      membersCount: 560,
      tags: ['Социальная помощь', 'Забота'],
    ),
    const Organization(
      id: '4',
      name: 'ОбразованиеДляВсех',
      description:
          'Бесплатные репетиторы, менторство и мастер-классы для детей и подростков из малообеспеченных семей.',
      mission:
          'Равный доступ к качественному образованию для каждого молодого человека в Алматы.',
      imageUrl: 'https://picsum.photos/seed/org4/400/200',
      contactEmail: 'learn@eduforall.kz',
      contactPhone: '+7 (727) 456-78-90',
      membersCount: 420,
      tags: ['Образование', 'Молодёжь'],
    ),
    const Organization(
      id: '5',
      name: 'Спасение животных Алматы',
      description:
          'Спасаем, лечим и находим дом бездомным животным. Проводим акции по ответственному содержанию питомцев.',
      mission: 'Город, где каждое животное окружено добротой и заботой.',
      imageUrl: 'https://picsum.photos/seed/org5/400/200',
      contactEmail: 'rescue@animalalmaty.kz',
      contactPhone: '+7 (727) 567-89-01',
      membersCount: 340,
      tags: ['Животные', 'Приюты'],
    ),
  ];

  static final List<VolunteerEvent> events = [
    VolunteerEvent(
      id: '1',
      title: 'Субботник в Центральном парке',
      description:
          'Собираемся на большую уборку в Центральном парке! Перчатки и мешки выдаём на месте. Берите хорошее настроение!',
      location: 'Центральный парк, Алматы',
      date: DateTime.now().add(const Duration(days: 3)),
      imageUrl: 'https://picsum.photos/seed/evt1/400/200',
      organizationName: 'Зелёный Алматы',
      spotsTotal: 100,
      spotsTaken: 67,
      tags: ['Экология', 'На улице'],
    ),
    VolunteerEvent(
      id: '2',
      title: 'Бесплатные уроки английского',
      description:
          'Еженедельные занятия английским для детей из малообеспеченных семей. Все уровни. Материалы предоставляем.',
      location: 'Библиотека, пр. Абая',
      date: DateTime.now().add(const Duration(days: 5)),
      imageUrl: 'https://picsum.photos/seed/evt2/400/200',
      organizationName: 'ОбразованиеДляВсех',
      spotsTotal: 30,
      spotsTaken: 22,
      tags: ['Образование', 'Языки'],
    ),
    VolunteerEvent(
      id: '3',
      title: 'Визит в дом престарелых',
      description:
          'Проведите время с пожилыми людьми: настольные игры, чтение, тёплые разговоры. Каждый визит дарит радость!',
      location: 'Центр заботы о пожилых, Алматы',
      date: DateTime.now().add(const Duration(days: 7)),
      imageUrl: 'https://picsum.photos/seed/evt3/400/200',
      organizationName: 'Добрые руки KZ',
      spotsTotal: 20,
      spotsTaken: 15,
      tags: ['Социальная помощь', 'Забота'],
    ),
    VolunteerEvent(
      id: '4',
      title: 'День волонтёра в приюте для животных',
      description:
          'Помогите ухаживать за животными: кормление, прогулки с собаками, общение с кошками и уборка вольеров.',
      location: 'Приют для животных, р-н Кок-Тобе',
      date: DateTime.now().add(const Duration(days: 10)),
      imageUrl: 'https://picsum.photos/seed/evt4/400/200',
      organizationName: 'Спасение животных Алматы',
      spotsTotal: 25,
      spotsTaken: 8,
      tags: ['Животные', 'На улице'],
    ),
    VolunteerEvent(
      id: '5',
      title: 'Марафон посадки деревьев',
      description:
          'Высаживаем 500 деревьев вдоль нового эко-коридора. Отличный шанс оставить свой след в городе!',
      location: 'Южный Алматы, пр. Аль-Фараби',
      date: DateTime.now().add(const Duration(days: 14)),
      imageUrl: 'https://picsum.photos/seed/evt5/400/200',
      organizationName: 'Зелёный Алматы',
      spotsTotal: 200,
      spotsTaken: 145,
      tags: ['Экология', 'На улице'],
    ),
    VolunteerEvent(
      id: '6',
      title: 'Сбор продуктов для нуждающихся',
      description:
          'Собираем и развозим продуктовые наборы семьям. Помогите с сортировкой, упаковкой и доставкой.',
      location: 'Волонтёрский центр, ул. Толе Би',
      date: DateTime.now().add(const Duration(days: 2)),
      imageUrl: 'https://picsum.photos/seed/evt6/400/200',
      organizationName: 'Добрые руки KZ',
      spotsTotal: 50,
      spotsTaken: 48,
      tags: ['Социальная помощь', 'Еда'],
    ),
  ];

  static const List<VolunteerGroup> groups = [
    VolunteerGroup(
      id: '1',
      name: 'Эко-воины',
      description:
          'Сообщество неравнодушных волонтёров, которые делают Алматы чище и зеленее каждый день.',
      imageUrl: 'https://picsum.photos/seed/grp1/400/200',
      membersCount: 234,
      category: 'Экология',
      isJoined: true,
    ),
    VolunteerGroup(
      id: '2',
      name: 'Менторы молодёжи',
      description:
          'Опытные волонтёры помогают молодым людям с учёбой, карьерой и развитием.',
      imageUrl: 'https://picsum.photos/seed/grp2/400/200',
      membersCount: 156,
      category: 'Образование',
    ),
    VolunteerGroup(
      id: '3',
      name: 'Друзья животных',
      description:
          'Группа для тех, кто любит животных и готов помогать приютам Алматы.',
      imageUrl: 'https://picsum.photos/seed/grp3/400/200',
      membersCount: 189,
      category: 'Животные',
    ),
    VolunteerGroup(
      id: '4',
      name: 'Помощь старшему поколению',
      description:
          'Волонтёры, которые навещают пожилых людей и помогают им в быту.',
      imageUrl: 'https://picsum.photos/seed/grp4/400/200',
      membersCount: 98,
      category: 'Социальная помощь',
    ),
    VolunteerGroup(
      id: '5',
      name: 'IT во благо',
      description:
          'Айтишники, которые помогают НКО и социальным проектам с технологиями.',
      imageUrl: 'https://picsum.photos/seed/grp5/400/200',
      membersCount: 112,
      category: 'Технологии',
    ),
    VolunteerGroup(
      id: '6',
      name: 'Горные чистильщики',
      description:
          'По выходным убираем горные тропы и предгорья вокруг Алматы.',
      imageUrl: 'https://picsum.photos/seed/grp6/400/200',
      membersCount: 203,
      category: 'Экология',
      isJoined: true,
    ),
  ];

  static const UserProfile currentUser = UserProfile(
    id: '1',
    name: 'Арсен',
    email: 'arsen@example.com',
    avatarUrl: 'https://picsum.photos/seed/avatar1/200/200',
    volunteerHours: 48,
    eventsAttended: 12,
    groupsJoined: 3,
    badges: ['Ранняя пташка', 'Эко-воин', 'Командный игрок'],
  );
}
