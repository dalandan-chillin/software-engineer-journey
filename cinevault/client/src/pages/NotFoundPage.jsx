export default function NotFoundPage() {
  return (
    <div className="mx-auto max-w-7xl px-4 pb-10 pt-32 text-center sm:px-6">
      <p className="text-sm font-medium uppercase tracking-widest text-cv-primary">
        404
      </p>
      <h1 className="mt-3 text-4xl font-bold">Page not found</h1>
      <p className="mt-3 text-cv-muted">
        The page you're looking for doesn't exist or was moved.
      </p>
    </div>
  );
}