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
      p(classes: 'mono xp-when', [
        if (entry.period.isNotEmpty) Component.text(entry.periodTbc == null ? entry.period : '${entry.period} '),
        if (entry.periodTbc != null) span(classes: 'tbc', [Component.text(entry.periodTbc!)]),
      ]),
      div([
        h3(classes: 'xp-role', [
          if (entry.roleTbc)
            span(classes: 'tbc', [Component.text('Title TBC')])
          else ...[
            Component.text(entry.branch == null ? entry.role : '${entry.role} '),
            if (entry.branch != null) span(classes: 'xp-branch', [Component.text(entry.branch!)]),
          ],
        ]),
        if (entry.org != null) p(classes: 'xp-org', [Component.text(entry.org!)]),
      ]),
      if (entry.roles.isEmpty && entry.description != null)
        p(classes: 'xp-desc', [Component.text(entry.description!)])
      else if (entry.roles.isNotEmpty)
        div(classes: 'xp-roles', [
          for (final role in entry.roles)
            div(classes: 'xp-role-item', [
              h4([
                Component.text('${role.title} '),
                span(classes: 'mono xp-role-when', [Component.text(role.period)]),
              ]),
              p(classes: 'xp-desc', [
                Component.text(role.tbcNote == null ? role.description : '${role.description} '),
                if (role.tbcNote != null) span(classes: 'tbc', [Component.text(role.tbcNote!)]),
              ]),
            ]),
        ]),
    ]);
  }
}
