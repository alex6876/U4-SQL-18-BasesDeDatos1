# Gestion de Produccion, Lineas de Montaje, Unidades, Inspeccion de Calidad y BOM en SQL (3FN)

Este repositorio contiene el script **SQL (DDL y DML)** elaborado a partir del modelo relacional normalizado en **Tercera Forma Normal (3FN)** aplicado a un sistema de gestion de manufactura y produccion que administra empleados, lineas de montaje, productos, ordenes de fabricacion, unidades producidas, inspecciones de calidad, componentes, composicion y estructura de materiales (BOM).

## En Que Consiste el Trabajo

El trabajo consiste en implementar el esquema relacional en **3FN** en SQL para estructurar la base de datos y ejecutar operaciones de carga, consulta, actualizacion y eliminacion sobre los registros del sistema de produccion:

- **Definicion de estructura (DDL):** Creacion de la base de datos `produccion_bom_3fn` y de sus 9 tablas (`Empleado`, `Linea_de_montaje`, `Producto`, `Orden_de_Fabricacion`, `Unidad`, `Inspeccion_de_calidad`, `Componente`, `Composicion` y `Detalle_BOM_producto`), estableciendo claves primarias (`PK`), claves foraneas (`FK`), restricciones `UNIQUE` y `NOT NULL`, y reglas `ON UPDATE` y `ON DELETE` para resguardar la integridad referencial.
- **Carga de registros (INSERT):** Insercion de datos iniciales respetando el orden de dependencia entre tablas y las relaciones entre operarios y supervisores, lineas de ensamblaje, articulos fabricados, ordenes emitidas, lotes o unidades elaboradas, controles de calidad, componentes y listas de materiales (BOM).
- **Consultas, filtros y ordenamientos (`SELECT`, `WHERE`, `DISTINCT`, `ORDER BY`):** Recuperacion de registros con seleccion de columnas, alias (`AS`), valores unicos (`DISTINCT`), condiciones logicas (`AND`), busqueda por patrones (`LIKE`), comprobacion de nulos (`IS NOT NULL`) y ordenamiento ascendente (`ASC`) y descendente (`DESC`).
- **Actualizacion y eliminacion de datos (`UPDATE`, `DELETE`):** Modificacion controlada de estados de unidades producidas y cantidades necesarias en composicion, y eliminacion puntual de registros en `Detalle_BOM_producto` manteniendo la coherencia del modelo.

<img width="360" height="73" alt="Captura de pantalla 2026-12-04 131438" src="https://github.com/user-attachments/assets/14fbdbf9-d7a5-4d6c-9138-1bba8618d490" />
