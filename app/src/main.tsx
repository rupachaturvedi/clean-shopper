import { StrictMode } from 'react'
import { createRoot } from 'react-dom/client'
import { HashRouter } from 'react-router-dom'
import './styles/tokens.css'
import './styles/global.css'
import App from './App.tsx'

// HashRouter (not BrowserRouter) so deep links to /browse and /assistant
// work on static hosts with no server-side rewrite rules — GitHub Pages
// in particular has no SPA fallback by default.
createRoot(document.getElementById('root')!).render(
  <StrictMode>
    <HashRouter>
      <App />
    </HashRouter>
  </StrictMode>,
)
