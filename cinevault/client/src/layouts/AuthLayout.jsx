import Logo from '@/components/Logo';

export default function AuthLayout({ heading, text, children }) {
  return (
    <div className="grid min-h-screen lg:grid-cols-2">
      {/* Left: branding panel (desktop only) */}
      <div className="relative hidden flex-col justify-between overflow-hidden bg-cv-surface p-12 lg:flex">
        <div className="absolute inset-0 bg-[radial-gradient(ellipse_at_top_left,rgba(139,92,246,0.35),transparent_55%),radial-gradient(ellipse_at_bottom_right,rgba(59,130,246,0.25),transparent_50%)]" />
        <div className="relative">
          <Logo />
        </div>
        <div className="relative max-w-md">
          <h2 className="text-4xl font-bold tracking-tight">{heading}</h2>
          <p className="mt-4 text-cv-muted">{text}</p>
        </div>
      </div>

      {/* Right: page content */}
      <div className="flex items-center justify-center px-4 py-12 sm:px-6">
        <div className="w-full max-w-sm">
          <div className="mb-8 lg:hidden">
            <Logo />
          </div>
          {children}
        </div>
      </div>
    </div>
  );
}