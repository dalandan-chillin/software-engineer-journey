export default function PlaceholderPage({ title }) {
  return (
    <div className="mx-auto max-w-7xl px-4 pb-10 pt-32 sm:px-6">
      <h1 className="text-3xl font-bold">{title}</h1>
      <p className="mt-3 text-cv-muted">
        The {title.toLowerCase()} catalog is built in Phase 6.
      </p>
    </div>
  );
}