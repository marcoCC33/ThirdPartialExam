import { body } from "express-validator";

export const createCategoryValidator = [
  body("name")
    .isString().withMessage("name must be a string").bail()
    .trim()
    .isLength({ min: 1, max: 255 }).withMessage("name must be between 1 and 255 characters"),
  body("description")
    .isString().withMessage("description must be a string").bail()
    .trim()
    .notEmpty().withMessage("description is required"),
];
