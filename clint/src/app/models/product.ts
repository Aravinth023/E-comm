export interface Product {
  id: number
  name: string
  description: string
  price: number
  pictureUrl: string
  productBrand: ProductBrand
}

export interface ProductBrand {
  id: number
  name: string
}
