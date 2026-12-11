import { api } from '../../../conf/Api'
import type { CategoriesResponse } from '../types'

export async function getCategories(page: number, limit: number): Promise<CategoriesResponse> {
  const { data } = await api.get<CategoriesResponse>('/categories', {
    params: { page, limit },
  })

  return data
}