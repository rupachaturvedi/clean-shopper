import { NavLink, Route, Routes, Navigate } from 'react-router-dom';
import BrowsePage from './pages/BrowsePage';
import AssistantPage from './pages/AssistantPage';
import ProductDetailPage from './pages/ProductDetailPage';
import './App.css';

export default function App() {
  return (
    <div className="app-shell">
      <nav className="dev-nav" aria-label="Prototype navigation">
        <NavLink to="/browse" className={({ isActive }) => (isActive ? 'active' : '')}>
          Browse
        </NavLink>
        <NavLink to="/assistant" className={({ isActive }) => (isActive ? 'active' : '')}>
          Assistant
        </NavLink>
      </nav>
      <main className="app-main">
        <Routes>
          <Route path="/" element={<Navigate to="/browse" replace />} />
          <Route path="/browse" element={<BrowsePage />} />
          <Route path="/assistant" element={<AssistantPage />} />
          <Route path="/product/:slug" element={<ProductDetailPage />} />
        </Routes>
      </main>
    </div>
  );
}
