import { body, param } from "express-validator";

export const createProductValidator = [
    body('name').isString().notEmpty({ ignore_whitespace: true }).withMessage('name is required'),
    body('description').isString().notEmpty({ ignore_whitespace: true }).withMessage('description is required'),
    body('price').not().isArray().isFloat({ min: 0 }).withMessage('invalid price'),
    body('stock').not().isArray().isInt({ min: 0 }).withMessage('invalid stock'),
];

export const updateProductValidator = [
    body('name').optional().isString().notEmpty({ ignore_whitespace: true }).withMessage('invalid name'),
    body('description').optional().isString().notEmpty({ ignore_whitespace: true }).withMessage('invalid description'),
    body('price').optional().not().isArray().isFloat({ min: 0 }).withMessage('invalid price'),
    body('stock').optional().not().isArray().isInt({ min: 0 }).withMessage('invalid stock'),
];

export const productIdValidator = param('id').isInt({ min: 1 }).withMessage('invalid product id');
