import { useEffect, useState } from 'react'
import { getCategories } from '../services/categories.service'
import type { CategoriesResponse } from '../types'

const pageSize = 4

export function CategoriesSection() {
  const [page, setPage] = useState(1)
  const [response, setResponse] = useState<CategoriesResponse | null>(null)
  const [isLoading, setIsLoading] = useState(true)
  const [hasError, setHasError] = useState(false)

  useEffect(() => {
    let ignoreResult = false

    async function loadCategories() {
      try {
        const data = await getCategories(page, pageSize)

        if (!ignoreResult) {
          setResponse(data)
        }
      } catch {
        if (!ignoreResult) {
          setHasError(true)
        }
      } finally {
        if (!ignoreResult) {
          setIsLoading(false)
        }
      }
    }

    void loadCategories()
    return () => {
      ignoreResult = true
    }
  }, [page])

  function changePage(nextPage: number) {
    setIsLoading(true)
    setHasError(false)
    setPage(nextPage)
  }

  return (
    <section aria-labelledby="categories-heading">
      <h2 id="categories-heading">Categorías</h2>

      {isLoading && <p role="status">Cargando categorías…</p>}
      {!isLoading && hasError && (
        <p role="alert">No se pudieron cargar las categorías.</p>
      )}
      {!isLoading && !hasError && response && (
        response.categories.length > 0 ? (
          <table>
            <tbody>
              <tr>
                {response.categories.map((category) => (
                  <td key={category.id}>
                    <h3>{category.name}</h3>
                    <p>{category.description}</p>
                  </td>
                ))}
              </tr>
            </tbody>
          </table>
        ) : (
          <p role="status">No hay categorías disponibles</p>
        )
      )}

      {!hasError && response && response.totalPages > 0 && (
        <nav aria-label="Paginación de categorías">
          <button
            type="button"
            disabled={isLoading || page <= 1}
            onClick={() => changePage(page - 1)}
          >
            Anterior
          </button>
          <span aria-live="polite">
            Página {page} de {response.totalPages}
          </span>
          <button
            type="button"
            disabled={isLoading || page >= response.totalPages}
            onClick={() => changePage(page + 1)}
          >
            Siguiente
          </button>
        </nav>
      )}
    </section>
  )
}