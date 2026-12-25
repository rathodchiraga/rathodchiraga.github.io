import 'package:jaspr/jaspr.dart';

import 'data.dart';
import 'widgets.dart';

Component _project(Json p) => el(
  'article',
  cls: card,
  children: [
    box(
      'w-full aspect-[16/9] rounded bg-background border border-border-subtle flex items-center justify-center overflow-hidden',
      [
        if ((p['image'] as String? ?? '').isEmpty)
          icon(p['icon'] as String, 'text-[36px] text-aqua-splash')
        else
          el(
            'img',
            cls: 'w-full h-full object-contain',
            attrs: {'src': p['image'] as String, 'alt': '${p['title']} screenshot'},
          ),
      ],
    ),
    txt('h3', 'font-headline text-headline-sm', p['title'] as String),
    txt('p', muted, p['description'] as String),
    tags(strings(p['tags'])),
    if ((p['store_url'] as String? ?? '').isNotEmpty)
      button('View on Google Play', p['store_url'] as String, primary: false),
  ],
);

Component homePage(SiteData data) {
  final me = data.profile;
  return box('', [
    el(
      'section',
      cls: '$wrap py-section lg:py-section-lg grid grid-cols-1 lg:grid-cols-12 gap-section items-center',
      children: [
        box('lg:col-span-7 flex flex-col items-start gap-gutter-lg', [
          txt(
            'span',
            'px-gutter-md py-gutter-sm rounded-full bg-card border border-border-subtle text-label-md text-aqua-splash',
            me['role'] as String,
          ),
          txt('h1', 'font-display text-display-lg-mobile md:text-display-lg', me['name'] as String),
          txt('p', 'text-body-lg text-on-surface-muted', me['tagline'] as String),
          box('flex flex-wrap gap-gutter-md', [
            button('View Projects', '/projects', iconName: 'arrow_forward'),
          ]),
        ]),
        box('lg:col-span-5 flex justify-center', [
          box('phone-glow w-full max-w-[300px] rounded-xl bg-card border-2 border-border-strong p-gutter-md', [
            box('rounded-lg bg-background border border-border-subtle p-gutter-md flex flex-col gap-gutter-sm', [
              txt('span', 'text-label-sm text-aqua-splash', 'Flutter Architecture'),
              txt('span', 'font-headline text-headline-sm', 'Cross-Platform'),
              for (final row in items(me['phone_rows']))
                box(
                  'rounded-sm bg-card border border-border-subtle p-gutter-sm flex items-center gap-gutter-sm text-body-sm',
                  [
                    icon(row['icon'] as String, 'text-[18px] text-aqua-splash'),
                    Component.text(row['label'] as String),
                  ],
                ),
            ]),
          ]),
        ]),
      ],
    ),
    el(
      'section',
      cls: '$wrap py-gutter-xl',
      children: [
        grid('md:grid-cols-3', [
          for (final h in items(me['highlights']))
            el(
              'article',
              cls: card,
              children: [
                icon(h['icon'] as String, 'text-[24px] text-aqua-splash'),
                txt('h2', 'font-headline text-headline-sm', h['title'] as String),
                txt('p', muted, h['text'] as String),
              ],
            ),
        ]),
      ],
    ),
    el(
      'section',
      cls: '$wrap py-section flex flex-col gap-gutter-xl',
      children: [
        txt('h2', h2Class, 'Featured Apps'),
        grid('md:grid-cols-3', [
          for (final p in items(data.projects['projects']))
            if (p['featured'] == true) _project(p),
        ]),
      ],
    ),
    banner(data),
  ]);
}

Component aboutPage(SiteData data) => box('', [
  pageHeader('About Me', data.profile['about'] as String),
  el(
    'section',
    cls: '$wrap flex flex-col gap-gutter-xl',
    children: [
      txt('h2', h2Class, 'Technical Skills'),
      grid('md:grid-cols-2', [
        for (final s in items(data.skills['groups']))
          el(
            'article',
            cls: card,
            children: [
              box('flex items-center gap-gutter-md text-aqua-splash', [
                icon(s['icon'] as String, 'text-[24px]'),
                txt('h3', 'font-headline text-headline-sm text-on-surface', s['title'] as String),
              ]),
              tags(strings(s['items'])),
            ],
          ),
      ]),
    ],
  ),
  banner(data),
]);

Component projectsPage(SiteData data) => box('', [
  pageHeader('Projects', data.projects['intro'] as String),
  el(
    'section',
    cls: wrap,
    children: [
      grid('md:grid-cols-2 lg:grid-cols-3', [for (final p in items(data.projects['projects'])) _project(p)]),
    ],
  ),
  banner(data),
]);

Component experiencePage(SiteData data) => box('', [
  pageHeader('Experience', data.experience['intro'] as String),
  el(
    'section',
    cls: wrap,
    children: [
      box('flex flex-col gap-gutter-lg border-l border-border-strong pl-gutter-lg', [
        for (final job in items(data.experience['jobs']))
          el(
            'article',
            cls: card,
            children: [
              txt('span', 'text-label-md text-aqua-splash', job['period'] as String),
              txt('h2', 'font-headline text-headline-md', job['role'] as String),
              txt('p', 'text-title-md text-on-surface-muted', job['company'] as String),
              txt('p', muted, job['summary'] as String),
              tags(strings(job['tags'])),
            ],
          ),
      ]),
    ],
  ),
  el(
    'section',
    cls: '$wrap pt-section flex flex-col gap-gutter-xl',
    children: [
      txt('h2', h2Class, 'Education'),
      grid('md:grid-cols-2', [
        for (final e in items(data.experience['education']))
          el(
            'article',
            cls: card,
            children: [
              icon('school', 'text-[24px] text-aqua-splash'),
              txt('h3', 'font-headline text-headline-sm', e['degree'] as String),
              txt('p', muted, '${e['college']}, ${e['year']}'),
            ],
          ),
      ]),
    ],
  ),
  banner(data),
]);

Component _field(String name, String label, {String type = 'text', bool multiline = false}) {
  const cls = 'w-full min-h-[48px] rounded bg-background border border-border-strong text-on-surface';
  final attrs = {'name': name, 'required': '', if (multiline) 'rows': '5' else 'type': type};
  return el(
    'label',
    cls: 'flex flex-col gap-gutter-sm text-label-lg',
    children: [
      Component.text(label),
      el(multiline ? 'textarea' : 'input', cls: cls, attrs: attrs),
    ],
  );
}

Component contactPage(SiteData data) {
  final me = data.profile;
  Component row(String iconName, String label, String value, String? href) => el(
    href == null ? 'div' : 'a',
    cls:
        'flex items-center gap-gutter-md p-gutter-md rounded bg-card border border-border-subtle hover:border-aqua-splash',
    attrs: href == null ? null : {'href': href},
    children: [
      icon(iconName, 'text-[22px] text-aqua-splash'),
      box('flex flex-col min-w-0', [
        txt('span', 'text-label-sm text-on-surface-muted', label),
        txt('span', 'text-body-md break-all', value),
      ]),
    ],
  );

  return box('pb-section', [
    pageHeader('Contact', 'Reach out by email or social links.'),
    el(
      'section',
      cls: '$wrap grid grid-cols-1 lg:grid-cols-12 gap-gutter-xl items-start',
      children: [
        box('lg:col-span-5 flex flex-col gap-gutter-md', [
          row('alternate_email', 'Email', me['email'] as String, 'mailto:${me['email']}'),
          row('person', 'LinkedIn', me['linkedin'] as String, 'https://${me['linkedin']}'),
          row('code', 'GitHub', me['github'] as String, 'https://${me['github']}'),
          row('location_on', 'Location', me['location'] as String, null),
        ]),
        el(
          'form',
          id: 'contact-form',
          cls: 'lg:col-span-7 bg-card border border-border-subtle rounded-lg p-gutter-xl flex flex-col gap-gutter-lg',
          attrs: {'data-email': me['email'] as String},
          children: [
            _field('name', 'Name'),
            _field('email', 'Email', type: 'email'),
            _field('message', 'Message', multiline: true),
            el(
              'button',
              cls: 'min-h-[48px] px-gutter-xl rounded bg-aqua-splash text-on-aqua-splash text-label-lg font-semibold',
              attrs: {'type': 'submit'},
              children: [Component.text('Open in Email App')],
            ),
            txt(
              'p',
              'text-body-sm text-on-surface-muted',
              'This opens your email app with the message filled in. Press Send there.',
            ),
          ],
        ),
      ],
    ),
    el('script', attrs: {'src': '/contact.js', 'defer': ''}),
  ]);
}
