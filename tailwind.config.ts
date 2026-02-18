import type { Config } from "tailwindcss";

const config: Config = {
  content: [
    "./src/pages/**/*.{js,ts,jsx,tsx,mdx}",
    "./src/components/**/*.{js,ts,jsx,tsx,mdx}",
    "./src/app/**/*.{js,ts,jsx,tsx,mdx}",
  ],
  theme: {
    extend: {
      fontFamily: {
        display: ['"Instrument Serif"', 'Georgia', 'serif'],
        body: ['"DM Sans"', 'system-ui', 'sans-serif'],
        mono: ['"JetBrains Mono"', 'monospace'],
      },
      colors: {
        ocean: {
          50: '#f0f7ff', 100: '#dfeeff', 200: '#b8dcff', 300: '#78bfff',
          400: '#2f9bff', 500: '#0078f0', 600: '#005dcd', 700: '#0049a6',
          800: '#003f89', 900: '#003571', 950: '#001d42',
        },
        ink: {
          50: '#f6f7f9', 100: '#eceef2', 200: '#d5d9e2', 300: '#b0b8c9',
          400: '#8592ab', 500: '#667391', 600: '#515d78', 700: '#434c62',
          800: '#3a4153', 900: '#333947', 950: '#0f1117',
        },
        coral: { 400: '#ff6b6b', 500: '#ff4757' },
        gold: { 400: '#ffc048', 500: '#f0a500' },
      },
      animation: {
        'fade-in': 'fadeIn 0.6s ease-out forwards',
        'slide-up': 'slideUp 0.6s ease-out forwards',
      },
      keyframes: {
        fadeIn: { '0%': { opacity: '0' }, '100%': { opacity: '1' } },
        slideUp: { '0%': { opacity: '0', transform: 'translateY(24px)' }, '100%': { opacity: '1', transform: 'translateY(0)' } },
      },
    },
  },
  plugins: [],
};
export default config;
