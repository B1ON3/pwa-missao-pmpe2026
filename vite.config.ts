import tailwindcss from '@tailwindcss/vite'
import react from '@vitejs/plugin-react'
import { defineConfig } from 'vite'
import { VitePWA } from 'vite-plugin-pwa'

// https://vite.dev/config/
export default defineConfig(({ mode }) => {
  // No GitHub Pages o app é servido em https://<usuario>.github.io/pwa-missao-pmpe2026/
  // O modo "ghpages" ajusta o base path; dev/preview continuam na raiz.
  const base = mode === 'ghpages' ? '/pwa-missao-pmpe2026/' : '/'

  return {
    base,
    plugins: [
      react(),
      tailwindcss(),
      VitePWA({
        registerType: 'autoUpdate',
        includeAssets: ['favicon.svg', 'apple-touch-icon.png'],
        manifest: {
          name: 'Missão PMPE 2026',
          short_name: 'PMPE 2026',
          description:
            'Preparação para o concurso da PMPE (Instituto AOCP). Criado por Bione e Duda para fardarem juntos no final da missão.',
          lang: 'pt-BR',
          display: 'standalone',
          orientation: 'portrait',
          theme_color: '#09090b',
          background_color: '#09090b',
          // start_url e scope usam o base path do deploy (a raiz em dev).
          start_url: base,
          scope: base,
          icons: [
            {
              src: `${base}icon-192.png`,
              sizes: '192x192',
              type: 'image/png',
              purpose: 'any',
            },
            {
              src: `${base}icon-512.png`,
              sizes: '512x512',
              type: 'image/png',
              purpose: 'any',
            },
            {
              src: `${base}icon-maskable-512.png`,
              sizes: '512x512',
              type: 'image/png',
              purpose: 'maskable',
            },
          ],
        },
        workbox: {
          globPatterns: ['**/*.{js,css,html,svg,png,ico,woff2}'],
          cleanupOutdatedCaches: true,
        },
      }),
    ],
  }
})
