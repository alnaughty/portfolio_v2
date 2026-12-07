import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../constants/data.dart';
import 'optimized_image.dart';

class HeroSection extends StatelessComponent {
  const HeroSection({super.key});

  @override
  Component build(BuildContext context) {
    return section(
      classes: 'hero',
      attributes: {'aria-labelledby': 'h-name'},
      [
        div(classes: 'grid', [
          p(classes: 'mono hero-meta', [
            span([Component.text(PersonalInfo.discipline)]),
            span([Component.text(PersonalInfo.location)]),
          ]),
          h1(id: 'h-name', classes: 'display', [
            span(classes: 'ln', [
              span([Component.text(PersonalInfo.firstName)]),
            ]),
            span(classes: 'ln', [
              span([Component.text(PersonalInfo.lastName)]),
            ]),
          ]),
          figure(classes: 'portrait', [
            const OptimizedImage(
              name: 'picture-duo',
              width: 688,
              height: 1024,
              alt: PersonalInfo.portraitAlt,
              priority: true,
            ),
            figcaption(classes: 'mono', [Component.text(PersonalInfo.coordinates)]),
          ]),
          div(classes: 'hero-body', [
            p(classes: 'lede', [Component.text(PersonalInfo.heroLede)]),
            p(classes: 'status mono', [
              span(classes: 'dot', attributes: {'aria-hidden': 'true'}, []),
              Component.text(PersonalInfo.status),
            ]),
            ul(classes: 'hero-links', [
              li([
                a(classes: 'btn btn-primary', href: '#work', [
                  Component.text('Selected work '),
                  span(attributes: {'aria-hidden': 'true'}, [Component.text('→')]),
                ]),
              ]),
              li([
                a(classes: 'btn btn-ghost', href: 'mailto:${PersonalInfo.email}', [
                  Component.text('Email'),
                ]),
              ]),
              li([
                a(
                  classes: 'link-quiet',
                  href: PersonalInfo.github,
                  attributes: {'rel': 'noopener'},
                  [Component.text('GitHub')],
                ),
              ]),
              li([
                a(
                  classes: 'link-quiet',
                  href: PersonalInfo.linkedin,
                  attributes: {'rel': 'noopener'},
                  [Component.text('LinkedIn')],
                ),
              ]),
            ]),
          ]),
        ]),
      ],
    );
  }
}
