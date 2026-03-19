Crea una app Flutter completa en un solo archivo main.dart para el negocio "AlaBurger al Carbón",
una hamburguesería al carbón ubicada en Ciudad Juárez, Chihuahua, México.

La app debe tener las siguientes características:

1. TEMA VISUAL:
   - Fondo oscuro casi negro (#1A0A00)
   - Colores principales: rojo oscuro (#8B0000), naranja fuego (#FF6D00), amarillo dorado (#FFD54F)
   - Estilo oscuro/fuego que transmite la experiencia "al carbón"

2. DRAWER (menú lateral) con:
   - Encabezado (DrawerHeader) que incluya:
     * Avatar circular del negocio cargado desde la red con URL:
       'https://raw.githubusercontent.com/fcsc2024/alaburger/main/logo.png'
     * Nombre: "🔥 AlaBurger al Carbón"
     * Dirección: "Av. Insurgentes 245, Cd. Juárez"
     * Teléfono: "(656) 123-4567"
     * Correo: "info@alaburger.mx"
   - 4 ListTile con icono, texto y acción de navegación (rutas nombradas):
     * 🍔 Productos → ruta '/productos'
     * 👤 Empleados → ruta '/empleados'
     * 🏪 Sucursales → ruta '/sucursales'
     * 📧 Contacto → ruta '/contacto'

3. RUTAS NOMBRADAS en MaterialApp:
   - '/'           → HomePage
   - '/productos'  → ProductosPage
   - '/empleados'  → EmpleadosPage
   - '/sucursales' → SucursalesPage
   - '/contacto'   → ContactoPage

4. CADA PÁGINA debe incluir:
   - AppBar con el nombre de la página y estilo AlaBurger
   - El mismo Drawer compartido
   - Una imagen centrada de 200x200 cargada desde GitHub
     (usar Image.network con URL de github raw, con errorBuilder)
   - Contenido propio de la página:
     * HomePage: bienvenida, barra de búsqueda, grid de categorías con imágenes
     * ProductosPage: lista de hamburguesas con imagen, nombre, descripción, precio y botón "+ Agregar"
     * EmpleadosPage: lista de empleados con nombre, puesto y turno
     * SucursalesPage: lista de sucursales con dirección, teléfono y horario
     * ContactoPage: datos de contacto, botón WhatsApp, botón Instagram

5. BottomNavigationBar con 4 tabs: Home, Menú, Carrito, Sucursales

6. Productos del menú AlaBurger:
   - Carne & Pollo — Al carbón con verduras frescas — $180 MXN
   - Triple — Triple carne con doble queso — $250 MXN
   - Ultra Queso — Queso derretido extra y tocino — $250 MXN
   - Gaseosa — Coca-Cola, Pepsi o refresco del día — $25 MXN
   - Vegana — Sin carne, llena de sabor — $150 MXN
   - Sencilla — Clásica al carbón con queso — $120 MXN


<img width="375" height="676" alt="image" src="https://github.com/user-attachments/assets/c285c2c7-0a31-49f6-a509-ce20bd58c945" />
<img width="379" height="647" alt="image" src="https://github.com/user-attachments/assets/ab0bb80d-3edd-4bd9-ab4a-9a73912ddf6d" />

<img width="384" height="680" alt="image" src="https://github.com/user-attachments/assets/df8d6c1b-cba5-4e77-8ebe-29b1ce3925fc" />
<img width="378" height="651" alt="image" src="https://github.com/user-attachments/assets/7f144905-2f5f-4ddb-a451-5ca905567b3b" />




   
