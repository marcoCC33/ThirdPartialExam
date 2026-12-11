import { Button } from '../atoms/Button'

interface PaginationProps {
  page: number
  totalPages: number
  isLoading: boolean
  onPageChange: (page: number) => void
}

export function Pagination({ page, totalPages, isLoading, onPageChange }: PaginationProps) {
  

  return (
    <nav aria-label="Paginación" className="mt-8 flex flex-wrap items-center justify-center gap-3 sm:gap-4">
      <Button disabled={isLoading || page <= 1} onClick={() => onPageChange(page - 1)}>
        Anterior
      </Button>
      <p aria-live="polite" className="text-sm tabular-nums text-slate-700">
        Página {page} de {totalPages}
      </p>
      <Button disabled={isLoading || page >= totalPages} onClick={() => onPageChange(page + 1)}>
        Siguiente
      </Button>
    </nav>
  )
}
