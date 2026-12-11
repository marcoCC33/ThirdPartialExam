export interface Product {
  id: number
  name: string
  description: string
  price: number
  stock: number
  imageUrl: string | null
}

export interface ProductsResponse {
  data: Product[]
  page: number
  limit: number
  count: number
}
