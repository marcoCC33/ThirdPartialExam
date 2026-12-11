export interface Category {
  id: number
  name: string
  description: string
}

export interface CategoriesResponse {
  categories: Category[]
  page: number
  limit: number
  total: number
  totalPages: number
}