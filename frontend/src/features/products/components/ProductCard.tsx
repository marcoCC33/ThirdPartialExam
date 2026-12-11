import type { Product } from '../types'

const priceFormat = new Intl.NumberFormat('es-MX', {
  minimumFractionDigits: 2,
  maximumFractionDigits: 2,
})

export function ProductCard({ product }: { product: Product }) {
  return (
    <article className="flex h-full flex-col overflow-hidden rounded-xl border border-stone-200 bg-white">
      <div className="grid aspect-[4/3] w-full place-items-center border-b border-stone-100 bg-stone-100">
        {product.imageUrl ? (
          <img
            src={product.imageUrl}
            alt={product.name}
            loading="lazy"
            className="h-full w-full object-contain"
          />
        ) : (
          <span className="text-sm text-slate-600">Sin imagen</span>
        )}
      </div>

      <div className="flex flex-1 flex-col gap-3 p-4">
        <h2 className="break-words text-lg font-semibold">{product.name}</h2>
        <p className="break-words text-sm text-slate-600">{product.description}</p>
        <dl className="mt-auto grid grid-cols-2 gap-3 border-t border-stone-100 pt-3 text-sm">
          <div>
            <dt className="text-slate-600">Precio</dt>
            <dd className="font-semibold text-teal-900">{priceFormat.format(product.price)}</dd>
          </div>
          <div>
            <dt className="text-slate-600">Existencias</dt>
            <dd className="font-semibold">{product.stock}</dd>
          </div>
        </dl>
      </div>
    </article>
  )
}
