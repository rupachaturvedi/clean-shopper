import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'

// https://vite.dev/config/
export default defineConfig({
  // GitHub Pages serves this at /clean-shopper/, not the domain root, so
  // the build needs a matching base path. Vercel serves from root, so
  // BASE_PATH is left unset there and this falls back to '/'.
  base: process.env.BASE_PATH || '/',
  plugins: [react()],
  server: {
    // Allows the temporary ngrok tunnel (or any future one — the free-tier
    // subdomain rotates each restart) to reach the dev server. Local-only
    // risk: this dev server isn't meant to be deployed as-is.
    allowedHosts: true,
  },
})
