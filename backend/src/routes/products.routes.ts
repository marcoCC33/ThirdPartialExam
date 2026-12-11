import { Router } from "express";
import { ProductController } from "../controllers/products.controller.ts";
import { paginationValidator } from "../validators/pagination.ts";
import { createProductValidator, productIdValidator, updateProductValidator } from "../validators/product.ts";
import { validate } from "../middlewares/validateData.ts";


export class ProductRoutes {
    static get router(): Router {
        const router = Router();
        const productController = new ProductController();

        router.get('/', paginationValidator, validate, productController.getProducts);
        router.get('/:id', productIdValidator, validate, productController.getProductById);
        router.post('/', createProductValidator, validate, productController.createProduct);
        router.put('/:id', productIdValidator, updateProductValidator, validate, productController.updateProductById);
        router.delete('/:id', productIdValidator, validate, productController.deleteProductById);

        return router;
    }
}

