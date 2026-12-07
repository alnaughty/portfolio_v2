import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../components/about_section.dart';
import '../components/contact_section.dart';
import '../components/experience_section.dart';
import '../components/footer.dart';
import '../components/header.dart';
import '../components/hero_section.dart';
import '../components/projects_section.dart';

class Home extends StatelessComponent {
  const Home({super.key});

  @override
  Component build(BuildContext context) {
    return Component.fragment([
      a(classes: 'skip', href: '#main', [Component.text('Skip to content')]),
      const SiteHeader(),
      main_(id: 'main', [
        const HeroSection(),
        const WorkSection(),
        const ExperienceSection(),
        const AboutSection(),
        const ContactSection(),
      ]),
      const Footer(),
    ]);
  }
}
