import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../constants/data.dart';

class AboutSection extends StatelessComponent {
  const AboutSection({super.key});

  @override
  Component build(BuildContext context) {
    return section(
      id: 'about',
      classes: 'sec',
      attributes: {'aria-labelledby': 'h-about'},
      [
        div(classes: 'grid', [
          header(classes: 'sec-head', [
            p(classes: 'mono sec-no', [Component.text('03')]),
            h2(id: 'h-about', classes: 'sec-title', [Component.text('About')]),
          ]),
          div(classes: 'sec-body about', [
            p(classes: 'about-lede', [Component.text(AboutData.lede)]),
            p(classes: 'about-p', [Component.text(AboutData.body)]),
            dl(classes: 'stack', [
              for (final row in AboutData.stack)
                div([
                  dt(classes: 'mono', [Component.text(row.label)]),
                  dd([Component.text(row.value)]),
                ]),
            ]),
          ]),
        ]),
      ],
    );
  }
}
