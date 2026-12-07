import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

/// AVIF, then WebP, then the JPEG master. Width and height stay on the img
/// so the layout does not jump before the file arrives.
class OptimizedImage extends StatelessComponent {
  const OptimizedImage({
    required this.name,
    required this.width,
    required this.height,
    required this.alt,
    this.priority = false,
    super.key,
  });

  final String name;
  final int width;
  final int height;
  final String alt;
  final bool priority;

  @override
  Component build(BuildContext context) {
    return Component.element(
      tag: 'picture',
      children: [
        source(type: 'image/avif', attributes: {'srcset': '/assets/$name.avif'}),
        source(type: 'image/webp', attributes: {'srcset': '/assets/$name.webp'}),
        img(
          src: '/assets/$name.jpg',
          alt: alt,
          width: width,
          height: height,
          loading: priority ? null : MediaLoading.lazy,
          attributes: {
            if (!priority) 'decoding': 'async',
            if (priority) 'fetchpriority': 'high',
          },
        ),
      ],
    );
  }
}
