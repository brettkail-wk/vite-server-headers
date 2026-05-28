import { defineConfig } from 'vite'

export default defineConfig({
  server: {
    headers: {
      'X-Powered-By': 'Vite',
    },
  },
})
