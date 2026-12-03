import MovieCard from '@/components/MovieCard';
import MovieCardSkeleton from '@/components/MovieCardSkeleton';
import ErrorState from '@/components/ErrorState';

const ROW_CLASS =
  'flex snap-x snap-mandatory gap-4 overflow-x-auto pb-4 [scrollbar-width:none] [&::-webkit-scrollbar]:hidden';

export default function PosterRow({
  title,
  items = [],
  status = 'success',
  onRetry,
}) {
  return (
    <section aria-busy={status === 'loading'}>
      <h2 className="mb-4 text-xl font-semibold sm:text-2xl">{title}</h2>

      {status === 'loading' && (
        <div className={ROW_CLASS}>
          {Array.from({ length: 6 }, (_, i) => (
            <MovieCardSkeleton key={i} />
          ))}
        </div>
      )}

      {status === 'error' && (
        <ErrorState message="We couldn't load this row." onRetry={onRetry} />
      )}

      {status === 'success' && items.length === 0 && (
        <p className="text-cv-muted">Nothing here yet.</p>
      )}

      {status === 'success' && items.length > 0 && (
        <div className={ROW_CLASS}>
          {items.map((item) => (
            <MovieCard key={item.id} {...item} />
          ))}
        </div>
      )}
    </section>
  );
}