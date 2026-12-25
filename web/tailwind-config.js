// Design tokens from the Stitch "Deep Ocean Portfolio" design system.
const type = (size, lineHeight, fontWeight, letterSpacing = '0px') => [size, { lineHeight, fontWeight, letterSpacing }];

tailwind.config = {
  theme: {
    extend: {
      colors: {
        'background': '#071A1F',
        'on-surface': '#F0EEE9',
        'on-surface-muted': '#A9BFC2',
        'card': '#0E2830',
        'surface-elevated': '#1B343C',
        'aqua-splash': '#85CFCB',
        'on-aqua-splash': '#071A1F',
        'aqua-hover': '#A5F0EC',
        'border-subtle': '#213338',
        'border-strong': '#374A4F',
      },
      borderRadius: { sm: '8px', DEFAULT: '12px', lg: '16px', xl: '24px' },
      spacing: {
        'gutter-xs': '4px', 'gutter-sm': '8px', 'gutter-md': '16px', 'gutter-lg': '24px',
        'gutter-xl': '32px', 'section': '64px', 'section-lg': '96px', 'page-margin': '32px',
      },
      fontFamily: {
        sans: ['Inter', 'sans-serif'],
        display: ['"Space Grotesk"', 'sans-serif'],
        headline: ['"Space Grotesk"', 'sans-serif'],
      },
      fontSize: {
        'display-lg': type('56px', '64px', '700', '-1px'),
        'display-lg-mobile': type('32px', '40px', '700', '-0.5px'),
        'headline-lg': type('36px', '44px', '700', '-0.5px'),
        'headline-lg-mobile': type('28px', '36px', '700', '-0.25px'),
        'headline-md': type('24px', '32px', '600', '-0.25px'),
        'headline-sm': type('20px', '28px', '600'),
        'title-md': type('18px', '26px', '600'),
        'body-lg': type('18px', '28px', '400'),
        'body-md': type('16px', '24px', '400'),
        'body-sm': type('14px', '20px', '400'),
        'label-lg': type('15px', '20px', '600', '0.1px'),
        'label-md': type('13px', '18px', '500', '0.2px'),
        'label-sm': type('12px', '16px', '500', '0.3px'),
      },
    },
  },
};