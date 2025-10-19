# Proyecto Base de Datos: Tienda Online

## 📌 Descripción
Este proyecto consiste en la implementación de una base de datos relacional para una **tienda en línea**.  
Permite gestionar información de clientes, productos, pedidos, detalles de pedidos y pagos, siguiendo **buenas prácticas de modelamiento relacional** y utilizando SQL estándar.  

El proyecto incluye:
- Modelo entidad-relación (ER) de la base de datos.
- Scripts SQL para crear tablas (DDL).
- Consultas de ejemplo para extracción de información (SELECT, JOIN, GROUP BY).
- Modificación de datos mediante DML (INSERT, UPDATE, DELETE).  

---

## 🗂 Estructura del repositorio

---

## 🏗 Modelo de Datos

El modelo de datos incluye las siguientes entidades:

| Entidad        | Descripción                              |
|----------------|------------------------------------------|
| `clientes`     | Información de los clientes de la tienda |
| `productos`    | Detalles de los productos disponibles    |
| `pedidos`      | Registro de pedidos realizados           |
| `pedido_items` | Detalles de los productos en cada pedido |
| `pagos`        | Registro de pagos asociados a los pedidos|

### Relaciones principales
- **Clientes → Pedidos**: 1:N  
- **Pedidos → Pedido_Items**: 1:N  
- **Productos → Pedido_Items**: 1:N  
- **Pedidos → Pagos**: 1:N  

*(Ver diagrama ER en `diagrams/tienda_online_ER.png`)*

---

## 💾 Scripts SQL

### 1. Creación de tablas (DDL)
Ubicado en `ddl/create_tables.sql`.  
Incluye la creación de todas las tablas, claves primarias, foráneas y restricciones de integridad.  

### 2. Modificación de datos (DML)
Ubicado en `dml/`.  
- `insert_data.sql` → Inserta clientes, productos, pedidos, items y pagos.  
- `update_data.sql` → Actualiza stock, total de pedidos y estado de pedidos.  
- `delete_data.sql` → Elimina pedidos cancelados, clientes o productos obsoletos.  

### 3. Consultas de ejemplo
Ubicado en `consultas/consultas.sql`.  
Incluye:
- SELECT simples y con filtros (`WHERE`).  
- JOIN entre tablas para obtener información combinada.  
- GROUP BY y HAVING para agregaciones y resúmenes.  
- Ordenamientos y límites (`ORDER BY`, `LIMIT`).  

---

## ⚙ Uso

1. Abrir MySQL Workbench o cualquier cliente SQL.  
2. Ejecutar `ddl/create_tables.sql` para crear la base de datos y tablas.  
3. Ejecutar `dml/insert_data.sql` para poblar la base de datos con datos de prueba.  
4. Ejecutar `consultas/consultas.sql` para ver ejemplos de extracción de información.  

---

## 📌 Notas
- Se recomienda ejecutar los scripts en **MySQL 8.0+**.  
- Mantener la integridad referencial: no eliminar registros sin considerar claves foráneas.  
- El diagrama ER está disponible en `diagrams/` en formato PNG y PDF para documentación visual.  

---
