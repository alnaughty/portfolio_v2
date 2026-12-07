import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

class SiteHeader extends StatelessComponent {
  const SiteHeader({super.key});

  @override
  Component build(BuildContext context) {
    final manila = DateTime.now().toUtc().add(const Duration(hours: 8));
    final hh = manila.hour.toString().padLeft(2, '0');
    final mm = manila.minute.toString().padLeft(2, '0');

    return header(id: 'top', classes: 'site-header', [
      div(classes: 'grid', [
        a(
          classes: 'wordmark',
          href: '#top',
          attributes: {'aria-label': 'Zeus Cajurao, home'},
          [Component.text('Zeus Cajurao')],
        ),
        nav(
          classes: 'nav',
          attributes: {'aria-label': 'Primary'},
          [
            ul([
              li([
                a(href: '#work', [Component.text('Work')]),
              ]),
              li([
                a(href: '#experience', [Component.text('Experience')]),
              ]),
              li([
                a(href: '#about', [Component.text('About')]),
              ]),
              li([
                a(href: '#contact', [Component.text('Contact')]),
              ]),
            ]),
          ],
        ),
        button(
          [
            span(classes: 'menu-label', [Component.text('Menu')]),
            span(classes: 'menu-glyph', attributes: {'aria-hidden': 'true'}, []),
          ],
          classes: 'menu-btn',
          type: ButtonType.button,
          attributes: {'aria-expanded': 'false', 'aria-controls': 'menu'},
        ),
        p(
          classes: 'clock mono',
          attributes: {'aria-hidden': 'true'},
          [
            span([Component.text('Calbayog')]),
            Component.text(' '),
            Component.element(tag: 'time', id: 'clock', children: [Component.text('$hh:$mm')]),
            Component.text(' '),
            span([Component.text('PHT')]),
          ],
        ),
      ]),
      div(
        id: 'menu',
        classes: 'menu-sheet',
        attributes: {'hidden': ''},
        [
          ul([
            _menuLink('01', 'Work', '#work'),
            _menuLink('02', 'Experience', '#experience'),
            _menuLink('03', 'About', '#about'),
            _menuLink('04', 'Contact', '#contact'),
          ]),
        ],
      ),
    ]);
  }

  static Component _menuLink(String index, String label, String href) {
    return li([
      a(href: href, [
        span(classes: 'mono', [Component.text(index)]),
        Component.text(label),
      ]),
    ]);
  }
}
