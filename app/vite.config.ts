import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'

// https://vite.dev/config/
export default defineConfig({
  plugins: [react()],
  server: {
    // Allows the temporary ngrok tunnel (or any future one — the free-tier
    // subdomain rotates each restart) to reach the dev server. Local-only
    // risk: this dev server isn't meant to be deployed as-is.
    allowedHosts: true,
  },
})
