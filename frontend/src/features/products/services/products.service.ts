import { api } from '../../../conf/Api'
import type { ProductsResponse } from '../types'

export async function getProducts(page: number, limit: number): Promise<ProductsResponse> {
  const { data } = await api.get<ProductsResponse>('/products', {
    params: { page, limit },
  })

  return data
}
