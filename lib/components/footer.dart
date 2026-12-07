import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

class Footer extends StatelessComponent {
  const Footer({super.key});

  @override
  Component build(BuildContext context) {
    return footer(classes: 'site-footer', [
      div(classes: 'grid', [
        p(classes: 'mono', [Component.text('© 2026 Zeus Cajurao')]),
        p(classes: 'mono foot-mid', [
          Component.text('Designed & built by Zeus Cajurao. Set in Syne and Familjen Grotesk.'),
        ]),
        p(classes: 'mono foot-top', [
          a(href: '#top', [Component.text('Back to top ↑')]),
        ]),
      ]),
    ]);
  }
}
