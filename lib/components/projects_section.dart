import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../constants/data.dart';
import 'optimized_image.dart';

class WorkSection extends StatelessComponent {
  const WorkSection({super.key});

  @override
  Component build(BuildContext context) {
    return section(
      id: 'work',
      classes: 'sec',
      attributes: {'aria-labelledby': 'h-work'},
      [
        div(classes: 'grid', [
          header(classes: 'sec-head', [
            p(classes: 'mono sec-no', [Component.text('01')]),
            h2(id: 'h-work', classes: 'sec-title', [Component.text('Selected work')]),
          ]),
          div(classes: 'sec-body', [
            for (final project in WorkData.projects) _project(project),
            div(classes: 'also', [
              h3(classes: 'mono also-h', [Component.text('Also')]),
              ul([
                for (final item in WorkData.also)
                  li([
                    span(classes: 'also-name', [Component.text(item.name)]),
                    span(classes: 'also-what', [Component.text(item.what)]),
                  ]),
              ]),
            ]),
          ]),
        ]),
      ],
    );
  }

  static Component _project(WorkItem project) {
    final tagClass = [
      'mono tag-hl',
      if (project.live) 'live',
      if (project.quiet) 'tag-quiet',
    ].join(' ');

    return article(classes: 'proj', [
      div(classes: 'proj-text', [
        if (project.tag != null)
          p(classes: tagClass, [
            if (project.live) span(classes: 'dot', attributes: {'aria-hidden': 'true'}, []),
            Component.text(project.tag!),
          ]),
        h3(classes: 'proj-title', [
          a(
            href: project.href,
            attributes: {'rel': 'noopener'},
            [
              Component.text('${project.title} '),
              span(classes: 'arr', attributes: {'aria-hidden': 'true'}, [Component.text('↗')]),
            ],
          ),
        ]),
        p(classes: 'proj-desc', [Component.text(project.description)]),
        dl(classes: 'meta', [
          for (final row in project.meta)
            div([
              dt(classes: 'mono', [Component.text(row.label)]),
              dd([
                if (row.links == null) ...[
                  if (row.value.isNotEmpty) Component.text(row.titleTbc ? '${row.value} ' : row.value),
                  if (row.titleTbc) span(classes: 'tbc', [Component.text('Title TBC')]),
                ] else
                  for (var i = 0; i < row.links!.length; i++) ...[
                    if (i > 0) Component.text(' · '),
                    a(
                      href: row.links![i].href,
                      attributes: {'rel': 'noopener'},
                      [
                        Component.text(row.links![i].label),
                      ],
                    ),
                  ],
              ]),
            ]),
        ]),
      ]),
      figure(classes: 'plate', [
        OptimizedImage(
          name: project.image,
          width: project.imageWidth,
          height: project.imageHeight,
          alt: project.alt,
        ),
        figcaption(classes: 'mono', [Component.text(project.caption)]),
      ]),
    ]);
  }
}
