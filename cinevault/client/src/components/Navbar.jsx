import { useEffect, useState } from 'react';
import { Link, NavLink } from 'react-router';
import { Menu, Search, X } from 'lucide-react';
import { Button } from '@/components/ui/button';
import { cn } from '@/lib/utils';
import Logo from '@/components/Logo';

const NAV_LINKS = [
  { label: 'Home',  to: '/' },
  { label: 'Movies',to: 'movies' },
  { label: 'Anime', to: 'anime' },
];

function desktopLinkClass({ isActive }) {
  return cn(
    'text-sm transition-colors hover:text-cv-text',
    isActive ? 'font-medium text-cv-text' : 'text-cv-muted'
  );
}

function mobileLinkClass({ isActive }) {
  return cn(
    'py-3 transition-colors hover:text-cv-text',
    isActive ? 'font-medium text-cv-text' : 'text-cv-muted'
  );
}

export default function Navbar() {
  const [scrolled, setScrolled] = useState(false);
  const [menuOpen, setMenuOpen] = useState(false);

  useEffect(() => {
    function handleScroll() {
      setScrolled(window.scrollY > 20);
    }
    handleScroll();
    window.addEventListener('scroll', handleScroll);
    return () => window.removeEventListener('scroll', handleScroll);
  }, []);

function closeMenu() {
        setMenuOpen(false);
}

  return (
    <header
      className={cn(
        'fixed inset-x-0 top-0 z-50 transition-colors duration-300',
        scrolled || menuOpen
          ? 'border-b border-white/10 bg-cv-bg/90 backdrop-blur'
          : 'bg-linear-to-b from-black/70 to-transparent'
      )}
    >
      <div className="mx-auto flex h-16 max-w-7xl items-center justify-between px-4 sm:px-6">
        <div className="flex items-center gap-8">
          <Logo />
          <nav className="hidden items-center gap-6 md:flex">
            {NAV_LINKS.map((link) => (
                <NavLink
                key={link.label}
                to={link.to}
                end={link.to === '/'}
                className="desktopLinkClass"
              >
                {link.label}
                </NavLink>
            ))}
          </nav>
        </div>

        <div className="flex items-center gap-2">
          <Button variant="ghost" size="icon" aria-label="Search">
            <Search />
          </Button>
          <div className="hidden items-center gap-2 md:flex">
            <Button variant="ghost" asChild>
              <Link to="/login">Login</Link>
            </Button>
            <Button asChild>
              <Link to="/signup">Sign Up</Link>
            </Button>
          </div>
          <Button
            variant="ghost"
            size="icon"
            className="md:hidden"
            aria-label="Toggle menu"
            onClick={() => setMenuOpen(!menuOpen)}
          >
            {menuOpen ? <X /> : <Menu />}
          </Button>
        </div>
      </div>

      {menuOpen && (
        <div className="border-t border-white/10 px-4 pb-4 md:hidden">
          <nav className="flex flex-col">
            {NAV_LINKS.map((link) => (
              <NavLink
                key={link.label}
                to={link.to}
                end={link.to === '/'}
                className={mobileLinkClass}
                onClick={closeMenu}
              >
                {link.label}
              </NavLink>
            ))}
          </nav>
          <div className="mt-2 flex gap-2">
            <Button variant="outline" className="flex-1" asChild>
              <Link to="/login" onClick={closeMenu}>Login</Link>
            </Button>
            <Button className="flex-1" asChild>
              <Link to="/signup" onClick={closeMenu}>Sign Up</Link>
            </Button>
          </div>
        </div>
      )}
    </header>
  );
}