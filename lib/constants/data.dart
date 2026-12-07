// Content for the portfolio. Display copy follows the design spec.
// `yearsOfExperience` is counted from May 2019; the spec spells that as "seven".

class MetaDataConfig {
  static const String title = 'Zeus Cajurao — Senior Flutter developer';
  static const String description =
      'Zeus Cajurao is a senior Flutter developer in Calbayog City, Samar, Philippines. Seven years building cross-platform apps with Dart, Firebase and Laravel.';
  static const String author = 'Zeus Cajurao';
  static const String keywords = 'Zeus Cajurao, Flutter, Dart, Jaspr, Firebase, Laravel, portfolio, Calbayog';
  static const String ogImage = '/assets/picture-duo.jpg';
  static const String twitterHandle = '@alnaughty';

  /// Still a placeholder domain. Do not emit it as a canonical URL.
  static const String siteUrl = 'https://zeuscajurao.dev';
  static const String themeColor = '#302F2C';
}

class PersonalInfo {
  static const String name = 'Zeus Cajurao';
  static const String firstName = 'Zeus';
  static const String lastName = 'Cajurao';
  static const String email = 'official.zeuscajurao@gmail.com';
  static const String github = 'https://github.com/alnaughty';
  static const String linkedin = 'https://www.linkedin.com/in/zeus-cajurao-600262243/';
  static const String formEndpoint = 'https://formsubmit.co/ajax/$email';

  static const String discipline = 'Software engineer';
  static const String location = 'Calbayog City, Samar, PH';
  static const String coordinates = '12°04′ N \u00A0124°36′ E';
  static const String status = 'Open to new opportunities';
  static const String heroLede =
      'Senior Flutter developer. Seven years building cross-platform apps, with Firebase and Laravel behind them.';
  static const String portraitAlt =
      'Black-and-white portrait of Zeus Cajurao in profile, treated as a cookies-and-cream duotone';

  static int get yearsOfExperience {
    final now = DateTime.now();
    final start = DateTime(2019, 5);
    var years = now.year - start.year;
    if (now.month < start.month || (now.month == start.month && now.day < start.day)) {
      years--;
    }
    return years;
  }
}

class AboutData {
  static const String lede =
      "I'm a Flutter developer with seven years of experience building cross-platform apps. My core is Dart and the Flutter ecosystem, including the web with Jaspr.";
  static const String body =
      "On the backend I work in Laravel and Firebase, and I'm picking up Python. I'm also exploring game development with the Flame engine and Web3 integration.";
  static const List<StackRow> stack = [
    StackRow('Mobile', 'Flutter, Dart, mobile architecture'),
    StackRow('Web', 'Jaspr'),
    StackRow('Backend', 'Laravel, Firebase, Cloud Functions, REST APIs'),
    StackRow('Learning', 'Python, Flame engine, Web3'),
    StackRow('Tooling', 'Git'),
  ];
}

class StackRow {
  const StackRow(this.label, this.value);
  final String label;
  final String value;
}

class WorkLink {
  const WorkLink(this.label, this.href);
  final String label;
  final String href;
}

class WorkMeta {
  const WorkMeta(this.label, {this.value = '', this.links, this.titleTbc = false});
  final String label;
  final String value;
  final List<WorkLink>? links;
  final bool titleTbc;
}

class WorkItem {
  const WorkItem({
    required this.title,
    required this.href,
    required this.description,
    required this.image,
    required this.imageWidth,
    required this.imageHeight,
    required this.alt,
    required this.caption,
    required this.meta,
    this.tag,
    this.live = false,
    this.quiet = false,
  });

  final String title;
  final String href;
  final String description;
  final String image;
  final int imageWidth;
  final int imageHeight;
  final String alt;
  final String caption;
  final List<WorkMeta> meta;
  final String? tag;
  final bool live;
  final bool quiet;
}

class AlsoItem {
  const AlsoItem(this.name, this.what);
  final String name;
  final String what;
}

class WorkData {
  static const List<WorkItem> projects = [
    WorkItem(
      title: 'Nom Nom Delivery',
      href: 'https://apps.apple.com/ph/app/nom-nom-delivery/id6739423049',
      tag: 'Career highlight',
      description:
          'A food delivery platform connecting people with global chains and local kitchens, with live tracking from preparation to the door. Built end to end, and built fast.',
      image: 'nomnom',
      imageWidth: 1024,
      imageHeight: 434,
      alt: 'Nom Nom store artwork: three phones showing restaurant menus, headline Global flavors, local delivery.',
      caption: 'Fig. 01 · Store artwork',
      meta: [
        WorkMeta('Role', value: 'Contractual, hybrid', titleTbc: true),
        WorkMeta('Stack', value: 'Flutter, Firebase, Laravel, Google Maps'),
        WorkMeta(
          'Live on',
          links: [
            WorkLink('App Store', 'https://apps.apple.com/ph/app/nom-nom-delivery/id6739423049'),
            WorkLink(
              'Google Play',
              'https://play.google.com/store/apps/details?id=com.nomnomapp.nomnom&hl=en',
            ),
          ],
        ),
      ],
    ),
    WorkItem(
      title: 'Tranyx',
      href: 'https://tranyx.app',
      tag: 'Live',
      live: true,
      description:
          'Services, jobs and rentals for the Philippine market, with in-app messaging, real-time location checkpoints and automated escrow releases.',
      image: 'tranyx',
      imageWidth: 1024,
      imageHeight: 434,
      alt: 'Tranyx launch artwork: a phone on a dark background, headline Hire services, find jobs, rent anything.',
      caption: 'Fig. 02 · Launch artwork',
      meta: [
        WorkMeta('Role', value: 'Engineering'),
        WorkMeta('Stack', value: 'Flutter, Jaspr, Firebase, Cloud Functions, Google Maps'),
        WorkMeta('Site', links: [WorkLink('tranyx.app', 'https://tranyx.app')]),
        WorkMeta('Next', value: 'Solana dApp Store (roadmap)'),
      ],
    ),
    WorkItem(
      title: 'ShapeYou',
      href: 'https://apps.apple.com/ph/app/shapeyou-fitness-nutrition/id1591572919',
      tag: 'Team lead',
      quiet: true,
      description:
          'A fitness and nutrition app for the French market, with personalised routines and progress tracking. Led the Flutter team and mentored three developers.',
      image: 'shapeyou',
      imageWidth: 1024,
      imageHeight: 576,
      alt: 'ShapeYou store artwork: collage of workout photos and store badges, headline in French.',
      caption: 'Fig. 03 · Store artwork',
      meta: [
        WorkMeta('Role', value: 'Team Leader, Studio Seizh (Qonvex, Philippine branch)'),
        WorkMeta('Stack', value: 'Flutter, Firebase, Laravel'),
        WorkMeta(
          'Live on',
          links: [
            WorkLink(
              'App Store',
              'https://apps.apple.com/ph/app/shapeyou-fitness-nutrition/id1591572919',
            ),
            WorkLink(
              'Google Play',
              'https://play.google.com/store/apps/details?id=com.tiboInShape.shapeyou',
            ),
          ],
        ),
      ],
    ),
  ];

  static const List<AlsoItem> also = [
    AlsoItem(
      'Leggo Driver',
      'Android driver app for a ride-hailing platform. Flutter, Riverpod, Google Navigation SDK, WebSockets.',
    ),
  ];
}

class NestedRole {
  const NestedRole({
    required this.title,
    required this.period,
    required this.description,
    this.tbcNote,
  });

  final String title;
  final String period;
  final String description;
  final String? tbcNote;
}

class ExperienceItem {
  const ExperienceItem({
    required this.period,
    this.periodTbc,
    this.role = '',
    this.roleTbc = false,
    this.org,
    this.branch,
    this.description,
    this.roles = const [],
  });

  final String period;
  final String? periodTbc;
  final String role;
  final bool roleTbc;
  final String? org;
  final String? branch;
  final String? description;
  final List<NestedRole> roles;
}

class ExperienceData {
  static const List<ExperienceItem> entries = [
    ExperienceItem(
      period: '7 months',
      periodTbc: 'Dates TBC',
      role: 'Flutter Developer, Android',
      org: 'Tech Tiera · Contractual, hybrid',
      description: 'Android applications in Flutter: native integrations and UI rendering performance.',
    ),
    ExperienceItem(
      period: '2024 – 2025',
      role: 'Software Developer',
      org: 'Freelance',
      description:
          'Custom mobile and web products for a range of clients: prototypes, MVPs and cloud integration on Firebase and Laravel.',
    ),
    ExperienceItem(
      period: '',
      periodTbc: 'Dates TBC',
      roleTbc: true,
      org: 'Nom Nom Delivery · Contractual, hybrid',
      description: 'Built the full delivery platform on Flutter, Firebase, Laravel and Google Maps.',
    ),
    ExperienceItem(
      period: '2019 – 2024',
      role: 'Studio Seizh',
      branch: 'Qonvex, Philippine branch',
      roles: [
        NestedRole(
          title: 'Senior Flutter Developer',
          period: '2019 – 2024',
          description:
              'Led the mobile team on scalable cross-platform apps. Standardised workflows, added real-time Firebase features and mentored junior developers. ShapeYou: led the Flutter team and mentored three developers.',
          tbcNote: 'Team Leader dates TBC',
        ),
        NestedRole(
          title: 'Mobile & Backend Developer',
          period: '2022 – 2024',
          description:
              'Held alongside the senior Flutter role: Flutter apps and Laravel APIs, end to end. Optimised data synchronisation and responsiveness.',
        ),
      ],
    ),
  ];
}
