import { ProductCard } from './ProductCard'
import type { Product } from '../types'

export function ProductContainer({ products }: { products: Product[] }) {
  return (
    <ul className="grid grid-cols-1 gap-5 sm:grid-cols-2 lg:grid-cols-4">
      {products.map((product) => (
        <li
          key={product.id}
          id={`product-${product.id}`}
          tabIndex={-1}
          className="min-w-0 rounded-xl focus:outline focus:outline-2 focus:outline-offset-2 focus:outline-teal-800"
        >
          <ProductCard product={product} />
        </li>
      ))}
    </ul>
  )
}
