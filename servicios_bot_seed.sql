-- Seed de servicios del bot para catálogo por categorías
-- Ejecuta este script una vez en la base de datos de LaptopFix.

-- 1) Asegurar categorías base
INSERT INTO categorias_servicios (nombre_categoria, descripcion_categoria, estatus)
SELECT 'Atencion servicio', 'Servicios de atencion y logistica de recepcion/recoleccion', 1
WHERE NOT EXISTS (
  SELECT 1 FROM categorias_servicios WHERE nombre_categoria = 'Atencion servicio'
);

-- 2) Servicios de atención/logística
INSERT INTO catalogo_servicios
  (nombre_servicio, descripcion_servicio, precio, fecha_creacion, palabras_clave, id_categoria, estatus)
SELECT
  'Diagnostico y revision en taller',
  'Pago anticipado; se toma a cuenta para el servicio',
  350.00,
  NOW(),
  'diagnostico,taller',
  COALESCE((SELECT id_categoria FROM categorias_servicios WHERE nombre_categoria = 'Atencion servicio' LIMIT 1), 4),
  1
WHERE NOT EXISTS (
  SELECT 1 FROM catalogo_servicios WHERE nombre_servicio = 'Diagnostico y revision en taller'
);

INSERT INTO catalogo_servicios
  (nombre_servicio, descripcion_servicio, precio, fecha_creacion, palabras_clave, id_categoria, estatus)
SELECT
  'Recoleccion en Queretaro (hasta 20 km)',
  'No incluye reparacion ni refacciones. Km adicional +$50',
  600.00,
  NOW(),
  'recoleccion,domicilio',
  COALESCE((SELECT id_categoria FROM categorias_servicios WHERE nombre_categoria = 'Atencion servicio' LIMIT 1), 4),
  1
WHERE NOT EXISTS (
  SELECT 1 FROM catalogo_servicios WHERE nombre_servicio = 'Recoleccion en Queretaro (hasta 20 km)'
);

INSERT INTO catalogo_servicios
  (nombre_servicio, descripcion_servicio, precio, fecha_creacion, palabras_clave, id_categoria, estatus)
SELECT
  'Recoleccion + diagnostico en taller',
  '$350 del diagnostico se toma a cuenta. Km adicional +$50',
  950.00,
  NOW(),
  'recoleccion,diagnostico',
  COALESCE((SELECT id_categoria FROM categorias_servicios WHERE nombre_categoria = 'Atencion servicio' LIMIT 1), 4),
  1
WHERE NOT EXISTS (
  SELECT 1 FROM catalogo_servicios WHERE nombre_servicio = 'Recoleccion + diagnostico en taller'
);

-- 3) Servicios de software
INSERT INTO catalogo_servicios
  (nombre_servicio, descripcion_servicio, precio, fecha_creacion, palabras_clave, id_categoria, estatus)
SELECT
  'Servicio de software en taller',
  'Servicio de software realizado en taller',
  900.00,
  NOW(),
  'software,taller',
  COALESCE((SELECT id_categoria FROM categorias_servicios WHERE nombre_categoria = 'Software' LIMIT 1), 1),
  1
WHERE NOT EXISTS (
  SELECT 1 FROM catalogo_servicios WHERE nombre_servicio = 'Servicio de software en taller'
);

INSERT INTO catalogo_servicios
  (nombre_servicio, descripcion_servicio, precio, fecha_creacion, palabras_clave, id_categoria, estatus)
SELECT
  'Servicio de software a domicilio (hasta 20 km)',
  'No incluye revision de hardware. Km adicional +$50',
  1500.00,
  NOW(),
  'software,domicilio',
  COALESCE((SELECT id_categoria FROM categorias_servicios WHERE nombre_categoria = 'Software' LIMIT 1), 1),
  1
WHERE NOT EXISTS (
  SELECT 1 FROM catalogo_servicios WHERE nombre_servicio = 'Servicio de software a domicilio (hasta 20 km)'
);

INSERT INTO catalogo_servicios
  (nombre_servicio, descripcion_servicio, precio, fecha_creacion, palabras_clave, id_categoria, estatus)
SELECT
  'Instalacion de perifericos a domicilio (hasta 20 km)',
  'Impresoras, pantallas, equipo de sonido. Km adicional +$50',
  1650.00,
  NOW(),
  'perifericos,domicilio',
  COALESCE((SELECT id_categoria FROM categorias_servicios WHERE nombre_categoria = 'Software' LIMIT 1), 1),
  1
WHERE NOT EXISTS (
  SELECT 1 FROM catalogo_servicios WHERE nombre_servicio = 'Instalacion de perifericos a domicilio (hasta 20 km)'
);

-- 4) Servicios de hardware
INSERT INTO catalogo_servicios
  (nombre_servicio, descripcion_servicio, precio, fecha_creacion, palabras_clave, id_categoria, estatus)
SELECT
  'Reparacion de hardware en taller',
  'No incluye costo de pieza',
  1300.00,
  NOW(),
  'hardware,taller',
  COALESCE((SELECT id_categoria FROM categorias_servicios WHERE nombre_categoria = 'Hardware' LIMIT 1), 2),
  1
WHERE NOT EXISTS (
  SELECT 1 FROM catalogo_servicios WHERE nombre_servicio = 'Reparacion de hardware en taller'
);

INSERT INTO catalogo_servicios
  (nombre_servicio, descripcion_servicio, precio, fecha_creacion, palabras_clave, id_categoria, estatus)
SELECT
  'Servicio de hardware a domicilio (hasta 20 km)',
  'No incluye costo de pieza. Km adicional +$50',
  1950.00,
  NOW(),
  'hardware,domicilio',
  COALESCE((SELECT id_categoria FROM categorias_servicios WHERE nombre_categoria = 'Hardware' LIMIT 1), 2),
  1
WHERE NOT EXISTS (
  SELECT 1 FROM catalogo_servicios WHERE nombre_servicio = 'Servicio de hardware a domicilio (hasta 20 km)'
);
