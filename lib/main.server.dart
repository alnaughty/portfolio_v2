import 'package:jaspr/dom.dart';
import 'package:jaspr/server.dart';

import 'app.dart';
import 'constants/data.dart';

void main() {
  // No client bundle: the page is static HTML plus a small script.js.
  // Shipping the Jaspr client runtime would cost a Dart compile and a
  // render-blocking script the page does not hydrate.
  Jaspr.initializeApp(
    options: const ServerOptions(),
  );

  runApp(
    Document(
      lang: 'en',
      title: MetaDataConfig.title,
      meta: {
        'description': MetaDataConfig.description,
        'theme-color': MetaDataConfig.themeColor,
        'author': MetaDataConfig.author,
        'keywords': MetaDataConfig.keywords,
        'og:title': MetaDataConfig.title,
        'og:description': MetaDataConfig.description,
        'og:url': MetaDataConfig.canonicalUrl,
        'og:image': MetaDataConfig.ogImage,
        'og:type': 'website',
        'twitter:card': 'summary_large_image',
        'twitter:title': MetaDataConfig.title,
        'twitter:description': MetaDataConfig.description,
        'twitter:image': MetaDataConfig.ogImage,
        'twitter:site': MetaDataConfig.twitterHandle,
        'twitter:creator': MetaDataConfig.twitterHandle,
      },
      head: [
        script(content: 'document.documentElement.classList.add("js")'),
        link(
          rel: 'preload',
          href: '/fonts/syne-500.woff2',
          as: 'font',
          type: 'font/woff2',
          attributes: {'crossorigin': ''},
        ),
        link(
          rel: 'preload',
          href: '/fonts/familjen-400.woff2',
          as: 'font',
          type: 'font/woff2',
          attributes: {'crossorigin': ''},
        ),
        link(
          rel: 'preload',
          href: '/assets/picture-duo.avif',
          as: 'image',
          type: 'image/avif',
          attributes: {'fetchpriority': 'high'},
        ),
        link(rel: 'canonical', href: MetaDataConfig.canonicalUrl),
        link(rel: 'stylesheet', href: '/styles.css'),
        link(rel: 'icon', href: '/favicon.ico'),
        link(rel: 'manifest', href: '/manifest.json'),
        script(src: '/script.js', defer: true),
      ],
      body: const App(),
    ),
  );
}
