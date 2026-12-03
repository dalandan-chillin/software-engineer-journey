import Hero from '@/components/Hero';
import PosterRow from '@/components/PosterRow';
import useAsync from '@/hooks/useAsync';

// ---------------------------------------------------------------
// TEMPORARY scaffolding. Phase 6 replaces everything in this block
// with real calls to our backend (TMDB metadata).
// ---------------------------------------------------------------
const placeholderFeatured = {
  title: 'Featured Title',
  overview:
    'This is placeholder text standing in for a real synopsis. Once the catalog is connected, this banner will show real titles with posters and backdrops from the backend.',
  year: 2026,
  rating: '8.1',
  runtime: '2h 04m',
  genres: ['Sci-Fi', 'Adventure'],
};

function makePlaceholders(label, count) {
  return Array.from({ length: count }, (_, i) => ({
    id: `${label}-${i + 1}`,
    title: `${label} Title ${i + 1}`,
    year: 2015 + i,
    rating: (6.5 + i * 0.3).toFixed(1),
  }));
}

const wait = (ms) => new Promise((resolve) => setTimeout(resolve, ms));

async function loadTrending() {
  await wait(1500);
  return makePlaceholders('Movie', 10);
}

async function loadAnime() {
  await wait(1000);
  return makePlaceholders('Anime', 10);
}

async function loadBroken() {
  await wait(1000);
  throw new Error('Simulated network failure');
}

async function loadEmpty() {
  await wait(800);
  return [];
}
// ---------------------------------------------------------------

function AsyncRow({ title, load }) {
  const { data, status, reload } = useAsync(load);
  return (
    <PosterRow
      title={title}
      items={data ?? []}
      status={status}
      onRetry={reload}
    />
  );
}

export default function HomePage() {
  return (
    <>
      <Hero {...placeholderFeatured} />
      <div className="mx-auto max-w-7xl space-y-10 px-4 py-10 sm:px-6">
        <AsyncRow title="Trending movies" load={loadTrending} />
        <AsyncRow title="Popular anime" load={loadAnime} />
        <AsyncRow title="Error state demo (always fails)" load={loadBroken} />
        <AsyncRow title="Empty state demo" load={loadEmpty} />
      </div>
    </>
  );
}