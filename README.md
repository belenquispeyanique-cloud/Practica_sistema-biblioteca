# Sistema de Gestión de Biblioteca

Aplicación web full-stack desarrollada con **Python (Flask)** y **MySQL** para administrar el inventario de libros y el control de préstamos de una biblioteca, con interfaz responsiva en **Bootstrap 5**, JavaScript asíncrono (`fetch`) y consulta automática de portadas mediante la API pública de **Open Library**.

---

## Características principales

### Gestión de Libros
* **Listado general y búsqueda por ID:** Visualización completa del catálogo y consulta individual.
* **Portadas automáticas:** Obtención dinámica de miniaturas por título desde Open Library sin bloquear la carga de las tablas.
* **Registro y edición:** Formularios conectados a la API REST para agregar libros nuevos o actualizar título, autor y stock.
* **Eliminación protegida:** Bloquea el borrado si el libro tiene préstamos activos en estado `pendiente` o historial asociado.

### Gestión de Préstamos
* **Registro con control de inventario:** Valida existencia y disponibilidad (`stock > 0`) antes de crear el préstamo y descuenta automáticamente `1` unidad del stock.
* **Devolución de ejemplares:** Marca préstamos como `devuelto`, registra la fecha de devolución y repone `+1` al stock del libro.
* **Consulta y eliminación:** Listado completo, búsqueda por ID y borrado de préstamos (reponiendo el stock si el préstamo eliminado estaba `pendiente`).

### Panel de Inicio
* **Resumen en tiempo real:** Indicadores de total de libros, stock disponible total, préstamos pendientes, préstamos devueltos, alertas de libros sin stock y actividad reciente.

---

## Tecnologías utilizadas

* **Backend:** Python 3, Flask, `flask-mysqldb`, `python-dotenv`
* **Base de datos:** MySQL
* **Frontend:** HTML5 (Jinja2), CSS3 (tipografía Poppins), Bootstrap 5, Bootstrap Icons, JavaScript (ES6+ / Fetch API)
* **API externa:** Open Library Search & Covers API

---

## Estructura del proyecto

```text
biblioteca_api/
├── app.py                  # Servidor Flask, rutas web y endpoints REST
├── .env                    # Variables de entorno para conexión a MySQL
├── static/
│   ├── css/
│   │   └── style.css       # Estilos personalizados
│   └── js/
│       └── main.js         # Lógica del cliente, llamadas fetch y portadas
└── templates/
    ├── base.html           # Plantilla base con barra de navegación y pie de página
    ├── inicio.html         # Vista principal y tarjetas de resumen
    ├── libros.html         # Listado general de libros
    ├── buscar_libro.html   # Búsqueda de libro por ID
    ├── registrar_libro.html# Formulario de registro de libro
    ├── modificar_libro.html# Formulario de edición de libro
    ├── prestamos.html      # Listado general de préstamos
    ├── buscar_prestamo.html# Búsqueda de préstamo por ID
    └── registrar_prestamo.html # Formulario de registro de préstamo