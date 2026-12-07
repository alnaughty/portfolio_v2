import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../constants/data.dart';

class ExperienceSection extends StatelessComponent {
  const ExperienceSection({super.key});

  @override
  Component build(BuildContext context) {
    return section(
      id: 'experience',
      classes: 'sec',
      attributes: {'aria-labelledby': 'h-exp'},
      [
        div(classes: 'grid', [
          header(classes: 'sec-head', [
            p(classes: 'mono sec-no', [Component.text('02')]),
            h2(id: 'h-exp', classes: 'sec-title', [Component.text('Experience')]),
          ]),
          ol(classes: 'sec-body xp', [
            for (final entry in ExperienceData.entries) _row(entry),
          ]),
        ]),
      ],
    );
  }

  static Component _row(ExperienceItem entry) {
    return li(classes: 'xp-row', [
      p(classes: 'mono xp-when', [Component.text(entry.period)]),
      div([
        h3(classes: 'xp-role', [
          Component.text(entry.branch == null ? entry.role : '${entry.role} '),
          if (entry.branch != null) span(classes: 'xp-branch', [Component.text(entry.branch!)]),
        ]),
        if (entry.org != null) p(classes: 'xp-org', [Component.text(entry.org!)]),
      ]),
      if (entry.description != null) p(classes: 'xp-desc', [Component.text(entry.description!)]),
    ]);
  }
}
