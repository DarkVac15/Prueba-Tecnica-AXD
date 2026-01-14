# Prueba Técnica – Hotel

## Requisitos
- Node.js >= 18
- MySQL
- npm 

## Instalación
1. Clonar repositorio
2. `npm install`
3. Crear base de datos en MySQL
4. Ejecutar script `cadena_hotelera.sql`
5. Crear `.env` con datos de conexión de la bd
6. `npm run dev ` para levantar el servidor

## Endpoints disponibles

- GET /api/hotel/sedes → lista de hoteles

- GET /api/hotel/disponibilidad?sede=X&tipo=Y&fechaInicio=YYYY-MM-DD&fechaFin=YYYY-MM-DD → disponibilidad
Con el segundo endpoint se puede verificar si hay habitaciones disponibles dependiendo de la sede, tipo de habitacion y fechas
| Sede        	| ID |
| ------------ 	| -- |
| Barranquilla 	| 1  |
| Cali		| 2  |
| Cartagena	| 3  |
| Bogota 	| 4  |

| Habitación	| ID |
| ---------- 	| -- |
| Estandar	| 1  |
| Premiun 	| 2  |
| VIP		| 3  |



