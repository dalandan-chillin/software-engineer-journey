import { TriangleAlert } from 'lucide-react';
import { Button } from '@/components/ui/button';

export default function ErrorState({
  message = 'Something went wrong.',
  onRetry,
}) {
  return (
    <div
      role="alert"
      className="flex flex-col items-start gap-3 rounded-xl border border-red-500/30 bg-red-500/10 p-5 sm:flex-row sm:items-center"
    >
      <TriangleAlert className="size-5 shrink-0 text-red-400" />
      <p className="flex-1 text-sm text-red-300">{message}</p>
      {onRetry && (
        <Button variant="outline" size="sm" onClick={onRetry}>
          Try again
        </Button>
      )}
    </div>
  );
}