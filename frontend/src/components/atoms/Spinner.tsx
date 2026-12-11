export function Spinner({ label }: { label: string }) {
  return (
    <div role="status" className="flex items-center justify-center gap-3 py-8 text-sm text-slate-700">
      <span
        aria-hidden="true"
        className="h-6 w-6 rounded-full border-2 border-teal-200 border-t-teal-800 motion-safe:animate-spin"
      />
      {label}
    </div>
  )
}
