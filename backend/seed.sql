-- Semilla para MySQL. Usa el nombre de base de datos configurado en DB_NAME.
-- Los productos existentes se conservan. La semilla identifica sus productos por nombre.
-- Imágenes de demostración de DummyJSON y Placehold.co.

SET NAMES utf8mb4 COLLATE utf8mb4_unicode_ci;

CREATE DATABASE IF NOT EXISTS `pos_repaso`
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE `pos_repaso`;

CREATE TABLE IF NOT EXISTS `Products` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(255) NOT NULL,
  `description` VARCHAR(255) NOT NULL,
  `price` FLOAT NOT NULL,
  `stock` INT NOT NULL,
  `imageUrl` VARCHAR(255) DEFAULT NULL,
  `isActive` TINYINT(1) DEFAULT 1,
  `createdAt` DATETIME NOT NULL,
  `updatedAt` DATETIME NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `Categories` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(255) NOT NULL,
  `description` VARCHAR(255) NOT NULL,
  `isActive` TINYINT(1) DEFAULT 1,
  `createdAt` DATETIME NOT NULL,
  `updatedAt` DATETIME NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `Users` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(255) NOT NULL,
  `lastName` VARCHAR(255) NOT NULL,
  `email` VARCHAR(255) NOT NULL,
  `password` VARCHAR(255) NOT NULL,
  `age` SMALLINT NOT NULL,
  `role` ENUM('admin', 'customer') DEFAULT 'customer',
  `isActive` TINYINT(1) DEFAULT 0,
  `refreshToken` VARCHAR(255) DEFAULT NULL,
  `createdAt` DATETIME NOT NULL,
  `updatedAt` DATETIME NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `Products` (
  `name`, `description`, `price`, `stock`, `imageUrl`, `isActive`, `createdAt`, `updatedAt`
)
SELECT seed.`name`, seed.`description`, seed.`price`, seed.`stock`, seed.`imageUrl`,
       1, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
FROM (
  VALUES
    ROW('Arroz blanco 1 kg', 'Arroz de grano largo para guarniciones y sopas.', 32.50, 80, 'https://cdn.dummyjson.com/product-images/groceries/rice/thumbnail.webp'),
    ROW('Frijol negro 1 kg', 'Frijol seco para preparar de olla o refrito.', 46.90, 64, 'https://placehold.co/640x480?text=Frijol+negro'),
    ROW('Pasta espagueti 500 g', 'Pasta de trigo seca para servir con tu salsa favorita.', 23.90, 48, 'https://placehold.co/640x480?text=Pasta+espagueti'),
    ROW('Leche entera 1 L', 'Leche de vaca entera para beber o usar en recetas.', 29.50, 42, 'https://cdn.dummyjson.com/product-images/groceries/milk/thumbnail.webp'),
    ROW('Café molido 250 g', 'Café de tueste medio para cafetera de filtro.', 98.00, 28, 'https://placehold.co/640x480?text=Cafe+molido'),
    ROW('Avena integral 500 g', 'Hojuelas de avena para desayunos y repostería.', 39.90, 55, 'https://placehold.co/640x480?text=Avena+integral'),
    ROW('Manzana roja 1 kg', 'Manzanas dulces para colaciones y ensaladas.', 49.90, 38, 'https://cdn.dummyjson.com/product-images/groceries/apple/thumbnail.webp'),
    ROW('Bistec de res 500 g', 'Corte de res rebanado para preparar a la plancha.', 142.00, 14, 'https://cdn.dummyjson.com/product-images/groceries/beef-steak/thumbnail.webp'),
    ROW('Alimento para gato 1 kg', 'Croquetas para gatos adultos.', 119.00, 20, 'https://cdn.dummyjson.com/product-images/groceries/cat-food/thumbnail.webp'),
    ROW('Pechuga de pollo 500 g', 'Pechuga sin hueso para hornear o preparar a la plancha.', 86.50, 19, 'https://cdn.dummyjson.com/product-images/groceries/chicken-meat/thumbnail.webp'),
    ROW('Aceite vegetal 1 L', 'Aceite de sabor neutro para cocinar y aderezar.', 47.90, 37, 'https://cdn.dummyjson.com/product-images/groceries/cooking-oil/thumbnail.webp'),
    ROW('Pepino 1 kg', 'Pepino fresco para ensaladas y botanas.', 25.00, 35, 'https://cdn.dummyjson.com/product-images/groceries/cucumber/thumbnail.webp'),
    ROW('Alimento para perro 2 kg', 'Croquetas para perros adultos.', 154.00, 17, 'https://cdn.dummyjson.com/product-images/groceries/dog-food/thumbnail.webp'),
    ROW('Huevo blanco 12 piezas', 'Docena de huevos para cocinar y hornear.', 48.50, 32, 'https://cdn.dummyjson.com/product-images/groceries/eggs/thumbnail.webp'),
    ROW('Filete de pescado 500 g', 'Filetes para preparar al horno o a la plancha.', 118.00, 12, 'https://cdn.dummyjson.com/product-images/groceries/fish-steak/thumbnail.webp'),
    ROW('Pimiento verde 500 g', 'Pimiento fresco de sabor suave para salteados.', 39.90, 22, 'https://cdn.dummyjson.com/product-images/groceries/green-bell-pepper/thumbnail.webp'),
    ROW('Chile verde 250 g', 'Chile fresco para salsas caseras y guisos.', 16.90, 34, 'https://cdn.dummyjson.com/product-images/groceries/green-chili-pepper/thumbnail.webp'),
    ROW('Miel de abeja 350 g', 'Miel en frasco para endulzar bebidas y postres.', 92.00, 24, 'https://cdn.dummyjson.com/product-images/groceries/honey-jar/thumbnail.webp'),
    ROW('Helado de vainilla 1 L', 'Helado cremoso para servir como postre.', 79.00, 15, 'https://cdn.dummyjson.com/product-images/groceries/ice-cream/thumbnail.webp'),
    ROW('Jugo de frutas 1 L', 'Bebida de frutas para servir fría.', 33.00, 36, 'https://cdn.dummyjson.com/product-images/groceries/juice/thumbnail.webp'),
    ROW('Kiwi 500 g', 'Kiwi fresco para ensaladas y licuados.', 57.00, 18, 'https://cdn.dummyjson.com/product-images/groceries/kiwi/thumbnail.webp'),
    ROW('Limón 1 kg', 'Limón fresco para aderezos y aguas frescas.', 35.00, 46, 'https://cdn.dummyjson.com/product-images/groceries/lemon/thumbnail.webp'),
    ROW('Moras 250 g', 'Moras para acompañar yogur y postres.', 52.00, 16, 'https://cdn.dummyjson.com/product-images/groceries/mulberry/thumbnail.webp'),
    ROW('Papa blanca 1 kg', 'Papa de uso general para guisos y puré.', 34.90, 50, 'https://cdn.dummyjson.com/product-images/groceries/potatoes/thumbnail.webp'),
    ROW('Proteína en polvo 500 g', 'Mezcla en polvo para preparar batidos.', 329.00, 10, 'https://cdn.dummyjson.com/product-images/groceries/protein-powder/thumbnail.webp'),
    ROW('Cebolla morada 1 kg', 'Cebolla de sabor intenso para ensaladas y encurtidos.', 39.50, 36, 'https://cdn.dummyjson.com/product-images/groceries/red-onions/thumbnail.webp'),
    ROW('Refresco 355 ml', 'Bebida carbonatada en lata individual.', 17.00, 72, 'https://cdn.dummyjson.com/product-images/groceries/soft-drinks/thumbnail.webp'),
    ROW('Fresa 500 g', 'Fresas frescas para licuados y postres.', 65.00, 21, 'https://cdn.dummyjson.com/product-images/groceries/strawberry/thumbnail.webp'),
    ROW('Pañuelos desechables 90 piezas', 'Caja de pañuelos de papel para el hogar.', 37.90, 30, 'https://cdn.dummyjson.com/product-images/groceries/tissue-paper-box/thumbnail.webp'),
    ROW('Agua natural 600 ml', 'Agua purificada en botella individual.', 12.50, 96, 'https://cdn.dummyjson.com/product-images/groceries/water/thumbnail.webp'),
    ROW('Espátula de bambú', 'Utensilio para mover alimentos en el sartén.', 39.00, 18, 'https://cdn.dummyjson.com/product-images/kitchen-accessories/bamboo-spatula/thumbnail.webp'),
    ROW('Vaso de aluminio negro', 'Vaso ligero para bebidas frías.', 64.90, 13, 'https://cdn.dummyjson.com/product-images/kitchen-accessories/black-aluminium-cup/thumbnail.webp'),
    ROW('Batidor de globo', 'Batidor manual para huevos, salsas y mezclas ligeras.', 59.00, 16, 'https://cdn.dummyjson.com/product-images/kitchen-accessories/black-whisk/thumbnail.webp'),
    ROW('Licuadora de vaso', 'Licuadora doméstica para batidos y salsas.', 689.00, 7, 'https://cdn.dummyjson.com/product-images/kitchen-accessories/boxed-blender/thumbnail.webp'),
    ROW('Wok de acero al carbono', 'Sartén hondo para saltear verduras y carnes.', 429.00, 8, 'https://cdn.dummyjson.com/product-images/kitchen-accessories/carbon-steel-wok/thumbnail.webp'),
    ROW('Tabla para picar', 'Tabla para cortar frutas y verduras.', 119.00, 14, 'https://cdn.dummyjson.com/product-images/kitchen-accessories/chopping-board/thumbnail.webp'),
    ROW('Exprimidor manual amarillo', 'Prensa manual para extraer jugo de cítricos.', 84.50, 17, 'https://cdn.dummyjson.com/product-images/kitchen-accessories/citrus-squeezer-yellow/thumbnail.webp'),
    ROW('Cortador de huevo', 'Utensilio para cortar huevos cocidos en rebanadas.', 63.90, 12, 'https://cdn.dummyjson.com/product-images/kitchen-accessories/egg-slicer/thumbnail.webp'),
    ROW('Colador de malla fina', 'Colador para tamizar harina o filtrar líquidos.', 92.00, 15, 'https://cdn.dummyjson.com/product-images/kitchen-accessories/fine-mesh-strainer/thumbnail.webp'),
    ROW('Rallador negro', 'Rallador manual para queso y verduras.', 106.00, 11, 'https://cdn.dummyjson.com/product-images/kitchen-accessories/grater-black/thumbnail.webp')
) AS seed (`name`, `description`, `price`, `stock`, `imageUrl`)
WHERE NOT EXISTS (
  SELECT 1
  FROM `Products` AS existing
  WHERE existing.`name` = seed.`name`
);
