import 'package:jaspr/jaspr.dart';

import 'data.dart';

Component el(String tag, {String? cls, String? id, Map<String, String>? attrs, List<Component>? children}) =>
    Component.element(tag: tag, id: id, classes: cls, attributes: attrs, children: children);

Component txt(String tag, String cls, String value, {String? id}) =>
    el(tag, cls: cls, id: id, children: [Component.text(value)]);

Component box(String cls, List<Component> children) => el('div', cls: cls, children: children);

Component icon(String name, [String cls = 'text-[20px]']) =>
    el('span', cls: 'material-symbols-outlined $cls', attrs: {'aria-hidden': 'true'}, children: [Component.text(name)]);

const wrap = 'max-w-7xl mx-auto px-gutter-md md:px-page-margin';
const card =
    'h-full bg-card border border-border-subtle rounded-lg p-gutter-lg flex flex-col gap-gutter-md hover:border-border-strong';
const h2Class = 'font-headline text-headline-lg-mobile md:text-headline-lg';
const muted = 'text-body-md text-on-surface-muted';

Component button(String label, String href, {bool primary = true, String? iconName}) => el(
  'a',
  cls:
      'inline-flex items-center justify-center gap-gutter-sm min-h-[48px] px-gutter-lg rounded text-label-lg font-semibold '
      '${primary ? 'bg-aqua-splash text-on-aqua-splash hover:bg-aqua-hover' : 'bg-card border border-border-strong hover:border-aqua-splash'}',
  attrs: {'href': href},
  children: [Component.text(label), if (iconName != null) icon(iconName)],
);

Component tags(List<String> values) => el(
  'ul',
  cls: 'flex flex-wrap gap-gutter-sm',
  children: [
    for (final v in values)
      txt('li', 'px-gutter-md py-gutter-xs rounded-sm bg-background border border-border-subtle text-label-md', v),
  ],
);

Component grid(String cols, List<Component> children) =>
    box('grid grid-cols-1 $cols gap-gutter-lg items-stretch', children);

Component pageHeader(String title, String intro) => el(
  'section',
  cls: '$wrap pt-section pb-gutter-xl flex flex-col gap-gutter-md',
  children: [
    txt('h1', 'font-display text-display-lg-mobile md:text-display-lg', title),
    txt('p', 'text-body-lg text-on-surface-muted max-w-prose', intro),
  ],
);

Component banner(SiteData data) => el(
  'section',
  cls: '$wrap py-section',
  children: [
    box(
      'bg-card border border-border-subtle rounded-lg p-gutter-xl flex flex-col md:flex-row md:items-center justify-between gap-gutter-lg',
      [
        box('flex flex-col gap-gutter-sm', [
          txt('h2', h2Class, data.profile['banner_title'] as String),
          txt('p', muted, data.profile['banner_text'] as String),
        ]),
        button('Contact', '/contact', iconName: 'mail'),
      ],
    ),
  ],
);

const _nav = [
  ('/', 'Home'),
  ('/about', 'About'),
  ('/projects', 'Projects'),
  ('/experience', 'Experience'),
  ('/contact', 'Contact'),
];

List<Component> _links(String current) => [
  for (final (path, label) in _nav)
    el(
      'a',
      cls:
          'inline-flex items-center min-h-[48px] px-gutter-md rounded text-label-lg font-semibold '
          '${path == current ? 'bg-surface-elevated border border-border-strong text-aqua-splash' : 'text-on-surface-muted hover:bg-card'}',
      attrs: {'href': path, if (path == current) 'aria-current': 'page'},
      children: [Component.text(label)],
    ),
];

/// Sticky header, page content and footer shared by every page.
Component shell(SiteData data, String path, Component content) {
  final name = data.profile['name'] as String;
  return box('min-h-screen flex flex-col', [
    el(
      'header',
      cls: 'sticky top-0 z-50 bg-background border-b border-border-subtle',
      children: [
        box('$wrap h-[80px] flex items-center justify-between gap-gutter-lg', [
          el(
            'a',
            cls: 'font-headline text-headline-sm hover:text-aqua-splash',
            attrs: {'href': '/'},
            children: [Component.text(name)],
          ),
          el('nav', cls: 'hidden lg:flex gap-gutter-sm', attrs: {'aria-label': 'Primary'}, children: _links(path)),
          box('hidden lg:block', [button('Hire Me', '/contact')]),
          // Mobile menu without JavaScript.
          el(
            'details',
            cls: 'lg:hidden',
            children: [
              el(
                'summary',
                cls: 'list-none cursor-pointer p-gutter-sm rounded bg-card',
                attrs: {'aria-label': 'Menu'},
                children: [icon('menu', 'text-[24px]')],
              ),
              el(
                'nav',
                cls:
                    'absolute left-0 right-0 top-[80px] flex flex-col gap-gutter-sm p-gutter-md bg-background border-b border-border-subtle',
                children: _links(path),
              ),
            ],
          ),
        ]),
      ],
    ),
    el('main', cls: 'flex-1', children: [content]),
    el(
      'footer',
      cls: 'border-t border-border-subtle',
      children: [
        box('$wrap py-gutter-xl flex flex-col sm:flex-row justify-between gap-gutter-md', [
          txt('span', 'text-body-sm text-on-surface-muted', '$name · ${data.profile['role']}'),
          el(
            'nav',
            cls: 'flex flex-wrap gap-gutter-md text-label-md text-on-surface-muted',
            children: [
              for (final (p, label) in _nav)
                el('a', cls: 'hover:text-aqua-splash', attrs: {'href': p}, children: [Component.text(label)]),
            ],
          ),
        ]),
      ],
    ),
  ]);
}
