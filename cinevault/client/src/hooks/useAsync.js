import { useCallback, useEffect, useState } from 'react';

// Runs an async function and tracks its status.
// IMPORTANT: asyncFn must be a stable reference (defined outside the
// component), otherwise this effect re-runs on every render.
export default function useAsync(asyncFn) {
  const [state, setState] = useState({
    status: 'loading',
    data: null,
    error: null,
  });
  const [attempt, setAttempt] = useState(0);

  useEffect(() => {
    let cancelled = false;

    asyncFn()
      .then((data) => {
        if (!cancelled) setState({ status: 'success', data, error: null });
      })
      .catch((error) => {
        if (!cancelled) setState({ status: 'error', data: null, error });
      });

    return () => {
      cancelled = true;
    };
  }, [asyncFn, attempt]);

  const reload = useCallback(() => {
    setState({ status: 'loading', data: null, error: null });
    setAttempt((n) => n + 1);
  }, []);

  return { ...state, reload };
}