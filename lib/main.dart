import 'package:flutter/material.dart';

void main() {
  runApp(const AlaBurgerApp());
}

class AlaBurgerApp extends StatelessWidget {
  const AlaBurgerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AlaBurger al Carbón',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFD32F2F),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF1A0A00),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomePage(),
        '/productos': (context) => const ProductosPage(),
        '/empleados': (context) => const EmpleadosPage(),
        '/sucursales': (context) => const SucursalesPage(),
        '/contacto': (context) => const ContactoPage(),
      },
    );
  }
}

// ── DRAWER COMPARTIDO ────────────────────────────────────────────────────────

class AlaBurgerDrawer extends StatelessWidget {
  const AlaBurgerDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: const Color(0xFF1A0A00),
      child: Column(
        children: [
          // Encabezado con imagen de avatar, nombre, dirección, teléfono, correo
          DrawerHeader(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF8B0000), Color(0xFF1A0A00)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Avatar del negocio desde la red
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: const Color(0xFFFF6D00), width: 3),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFFF6D00).withOpacity(0.5),
                        blurRadius: 12,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: ClipOval(
                    child: Image.network(
                      'https://raw.githubusercontent.com/fcsc2024/alaburger/main/logo.png',
                      width: 75,
                      height: 75,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        width: 75,
                        height: 75,
                        color: const Color(0xFF8B0000),
                        child: const Icon(Icons.local_fire_department,
                            color: Color(0xFFFF6D00), size: 40),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  '🔥 AlaBurger al Carbón',
                  style: TextStyle(
                    color: Color(0xFFFFD54F),
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 2),
                const Text(
                  'Av. Insurgentes 245, Cd. Juárez',
                  style: TextStyle(color: Colors.white70, fontSize: 10),
                  textAlign: TextAlign.center,
                ),
                const Text(
                  '📞 (656) 123-4567  ✉ info@alaburger.mx',
                  style: TextStyle(color: Colors.white60, fontSize: 9),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),

          // ListTiles de navegación
          _DrawerTile(
            icon: Icons.lunch_dining,
            label: 'Productos',
            ruta: '/productos',
          ),
          _DrawerTile(
            icon: Icons.badge,
            label: 'Empleados',
            ruta: '/empleados',
          ),
          _DrawerTile(
            icon: Icons.store,
            label: 'Sucursales',
            ruta: '/sucursales',
          ),
          _DrawerTile(
            icon: Icons.contact_mail,
            label: 'Contacto',
            ruta: '/contacto',
          ),

          const Spacer(),
          const Divider(color: Colors.white24),
          const Padding(
            padding: EdgeInsets.all(12),
            child: Text(
              'Francisco Santiago Carrasco Correa · 6°I',
              style: TextStyle(color: Colors.white38, fontSize: 10),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}

class _DrawerTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String ruta;

  const _DrawerTile({
    required this.icon,
    required this.label,
    required this.ruta,
  });

  @override
  Widget build(BuildContext context) {
    final bool isActive = ModalRoute.of(context)?.settings.name == ruta;

    return ListTile(
      leading: Icon(
        icon,
        color: isActive ? const Color(0xFFFF6D00) : const Color(0xFFFFD54F),
      ),
      title: Text(
        label,
        style: TextStyle(
          color: isActive ? const Color(0xFFFF6D00) : Colors.white,
          fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      tileColor: isActive ? Colors.white.withOpacity(0.05) : null,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      onTap: () {
        Navigator.pop(context); // cierra el drawer
        if (ModalRoute.of(context)?.settings.name != ruta) {
          Navigator.pushNamed(context, ruta);
        }
      },
    );
  }
}

// ── APPBAR COMPARTIDA ────────────────────────────────────────────────────────

AppBar alaburgerAppBar(String titulo, BuildContext context) {
  return AppBar(
    backgroundColor: const Color(0xFF8B0000),
    foregroundColor: Colors.white,
    title: Row(
      children: [
        const Icon(Icons.local_fire_department,
            color: Color(0xFFFF6D00), size: 22),
        const SizedBox(width: 6),
        Text(
          titulo,
          style: const TextStyle(
            color: Color(0xFFFFD54F),
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ],
    ),
    actions: [
      IconButton(
        icon: const Icon(Icons.shopping_cart_outlined),
        onPressed: () {},
      ),
    ],
  );
}

// ── WIDGET: Imagen centrada desde GitHub ─────────────────────────────────────

class PaginaImagen extends StatelessWidget {
  final String imageUrl;
  final String titulo;

  const PaginaImagen({super.key, required this.imageUrl, required this.titulo});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFFF6D00), width: 3),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFFF6D00).withOpacity(0.4),
                  blurRadius: 20,
                  spreadRadius: 4,
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(13),
              child: Image.network(
                imageUrl,
                width: 200,
                height: 200,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  color: const Color(0xFF3D0000),
                  child: const Icon(Icons.image_not_supported,
                      color: Colors.white38, size: 60),
                ),
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Container(
                    color: const Color(0xFF3D0000),
                    child: const Center(
                      child: CircularProgressIndicator(
                          color: Color(0xFFFF6D00)),
                    ),
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            titulo,
            style: const TextStyle(
              color: Color(0xFFFFD54F),
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// PÁGINA: HOME
// ══════════════════════════════════════════════════════════════════════════════

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: alaburgerAppBar('AlaBurger | Inicio', context),
      drawer: const AlaBurgerDrawer(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Banner de bienvenida
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF8B0000), Color(0xFF1A0A00)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Row(
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '¡Bienvenido! 🔥',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Francisco Santiago · 6°I',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                          color: const Color(0xFFFF6D00), width: 2),
                    ),
                    child: ClipOval(
                      child: Image.network(
                        'https://raw.githubusercontent.com/fcsc2024/alaburger/main/logo.png',
                        width: 55,
                        height: 55,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          width: 55,
                          height: 55,
                          color: const Color(0xFF8B0000),
                          child: const Icon(Icons.local_fire_department,
                              color: Color(0xFFFF6D00)),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Barra de búsqueda
            Padding(
              padding: const EdgeInsets.all(16),
              child: TextField(
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: 'Buscar hamburguesas...',
                  hintStyle: const TextStyle(color: Colors.white38),
                  prefixIcon: const Icon(Icons.search, color: Color(0xFFFF6D00)),
                  filled: true,
                  fillColor: const Color(0xFF2A1000),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),

            // Categorías
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: Text(
                'Categorías',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            // Grid de categorías
            Padding(
              padding: const EdgeInsets.all(12),
              child: GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                children: [
                  _CategoriaCard(
                    nombre: 'Carne & Pollo',
                    imageUrl:
                        'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=400',
                    onTap: () => Navigator.pushNamed(context, '/productos'),
                  ),
                  _CategoriaCard(
                    nombre: 'Triple',
                    imageUrl:
                        'https://images.unsplash.com/photo-1550547660-d9450f859349?w=400',
                    onTap: () => Navigator.pushNamed(context, '/productos'),
                  ),
                  _CategoriaCard(
                    nombre: 'Ultra Queso',
                    imageUrl:
                        'https://images.unsplash.com/photo-1586190848861-99aa4a171e90?w=400',
                    onTap: () => Navigator.pushNamed(context, '/productos'),
                  ),
                  _CategoriaCard(
                    nombre: 'Gaseosas',
                    imageUrl:
                        'https://images.unsplash.com/photo-1622483767028-3f66f32aef97?w=400',
                    onTap: () => Navigator.pushNamed(context, '/productos'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _AlaBurgerBottomBar(currentIndex: 0),
    );
  }
}

class _CategoriaCard extends StatelessWidget {
  final String nombre;
  final String imageUrl;
  final VoidCallback onTap;

  const _CategoriaCard({
    required this.nombre,
    required this.imageUrl,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        fit: StackFit.expand,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              imageUrl,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(color: const Color(0xFF3D0000)),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              gradient: LinearGradient(
                colors: [Colors.transparent, Colors.black.withOpacity(0.7)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
              border: Border.all(color: const Color(0xFF8B0000), width: 1.5),
            ),
          ),
          Positioned(
            bottom: 8,
            left: 8,
            right: 8,
            child: Text(
              nombre,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// PÁGINA: PRODUCTOS (Menú)
// ══════════════════════════════════════════════════════════════════════════════

class ProductosPage extends StatelessWidget {
  const ProductosPage({super.key});

  static const _productos = [
    {
      'nombre': 'Carne & Pollo',
      'desc': 'Al carbón con verduras frescas',
      'precio': '\$180 MXN',
      'img': 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=400',
    },
    {
      'nombre': 'Triple',
      'desc': 'Triple carne con doble queso',
      'precio': '\$250 MXN',
      'img': 'https://images.unsplash.com/photo-1550547660-d9450f859349?w=400',
    },
    {
      'nombre': 'Ultra Queso',
      'desc': 'Queso derretido extra y tocino',
      'precio': '\$250 MXN',
      'img': 'https://images.unsplash.com/photo-1586190848861-99aa4a171e90?w=400',
    },
    {
      'nombre': 'Gaseosa',
      'desc': 'Coca-Cola, Pepsi o refresco del día',
      'precio': '\$25 MXN',
      'img': 'https://images.unsplash.com/photo-1622483767028-3f66f32aef97?w=400',
    },
    {
      'nombre': 'Vegana',
      'desc': 'Sin carne, llena de sabor',
      'precio': '\$150 MXN',
      'img': 'https://images.unsplash.com/photo-1520072959219-c595dc870360?w=400',
    },
    {
      'nombre': 'Sencilla',
      'desc': 'Clásica al carbón con queso',
      'precio': '\$120 MXN',
      'img': 'https://images.unsplash.com/photo-1553979459-d2229ba7433b?w=400',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: alaburgerAppBar('Menú AlaBurger', context),
      drawer: const AlaBurgerDrawer(),
      body: Column(
        children: [
          // Imagen centrada 200x200 desde GitHub
          const SizedBox(height: 16),
          PaginaImagen(
            imageUrl:
                'https://raw.githubusercontent.com/fcsc2024/alaburger/main/menu.png',
            titulo: 'Nuestro Menú',
          ),
          const SizedBox(height: 12),

          // Banner de info
          Container(
            color: const Color(0xFF8B0000),
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
            child: const Text(
              '🔥 Sucursales Promo · Todo al carbón · Envío disponible',
              style: TextStyle(color: Colors.white, fontSize: 12),
              textAlign: TextAlign.center,
            ),
          ),

          // Lista de productos
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: _productos.length,
              itemBuilder: (context, index) {
                final p = _productos[index];
                return _ProductoTile(
                  nombre: p['nombre']!,
                  descripcion: p['desc']!,
                  precio: p['precio']!,
                  imageUrl: p['img']!,
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: _AlaBurgerBottomBar(currentIndex: 1),
    );
  }
}

class _ProductoTile extends StatelessWidget {
  final String nombre;
  final String descripcion;
  final String precio;
  final String imageUrl;

  const _ProductoTile({
    required this.nombre,
    required this.descripcion,
    required this.precio,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFF2A1000),
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(8),
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(
            imageUrl,
            width: 70,
            height: 70,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(
              width: 70,
              height: 70,
              color: const Color(0xFF3D0000),
              child: const Icon(Icons.lunch_dining, color: Colors.white38),
            ),
          ),
        ),
        title: Text(
          nombre,
          style: const TextStyle(
              color: Colors.white, fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(descripcion,
                style: const TextStyle(color: Colors.white54, fontSize: 12)),
            const SizedBox(height: 4),
            Text(precio,
                style: const TextStyle(
                    color: Color(0xFFFF6D00), fontWeight: FontWeight.bold)),
          ],
        ),
        trailing: ElevatedButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('$nombre agregado al carrito 🔥'),
                backgroundColor: const Color(0xFF8B0000),
              ),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFD32F2F),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            textStyle: const TextStyle(fontSize: 12),
          ),
          child: const Text('+ Agregar'),
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// PÁGINA: EMPLEADOS
// ══════════════════════════════════════════════════════════════════════════════

class EmpleadosPage extends StatelessWidget {
  const EmpleadosPage({super.key});

  static const _empleados = [
    {'nombre': 'Carlos Medina', 'puesto': 'Parrillero Chef', 'turno': 'Mañana'},
    {'nombre': 'Lupita Torres', 'puesto': 'Cajera', 'turno': 'Tarde'},
    {'nombre': 'Ernesto Vega', 'puesto': 'Repartidor', 'turno': 'Noche'},
    {'nombre': 'Sofía Ramos', 'puesto': 'Atención al cliente', 'turno': 'Mañana'},
    {'nombre': 'Miguel Ortiz', 'puesto': 'Cocina', 'turno': 'Tarde'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: alaburgerAppBar('Empleados', context),
      drawer: const AlaBurgerDrawer(),
      body: Column(
        children: [
          const SizedBox(height: 16),
          // Imagen centrada 200x200 desde GitHub
          PaginaImagen(
            imageUrl:
                'https://raw.githubusercontent.com/fcsc2024/alaburger/main/empleados.png',
            titulo: 'Nuestro Equipo',
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: _empleados.length,
              itemBuilder: (context, index) {
                final e = _empleados[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2A1000),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                        color: const Color(0xFF8B0000).withOpacity(0.4)),
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: const Color(0xFF8B0000),
                      child: Text(
                        e['nombre']![0],
                        style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                    title: Text(e['nombre']!,
                        style: const TextStyle(color: Colors.white)),
                    subtitle: Text(e['puesto']!,
                        style: const TextStyle(color: Colors.white54)),
                    trailing: Chip(
                      label: Text(e['turno']!,
                          style: const TextStyle(
                              color: Colors.white, fontSize: 11)),
                      backgroundColor: const Color(0xFFD32F2F),
                      padding: EdgeInsets.zero,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: _AlaBurgerBottomBar(currentIndex: 0),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// PÁGINA: SUCURSALES
// ══════════════════════════════════════════════════════════════════════════════

class SucursalesPage extends StatelessWidget {
  const SucursalesPage({super.key});

  static const _sucursales = [
    {
      'nombre': 'AlaBurger Centro',
      'dir': 'Av. Insurgentes 245, Cd. Juárez',
      'tel': '(656) 123-4567',
      'horario': 'Lun-Dom 11:00 - 23:00',
    },
    {
      'nombre': 'AlaBurger Juárez Norte',
      'dir': 'Blvd. Zaragoza 1890, Cd. Juárez',
      'tel': '(656) 234-5678',
      'horario': 'Lun-Dom 12:00 - 22:00',
    },
    {
      'nombre': 'AlaBurger Oriente',
      'dir': 'Av. De las Torres 3300, Cd. Juárez',
      'tel': '(656) 345-6789',
      'horario': 'Mar-Dom 11:00 - 22:00',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: alaburgerAppBar('Sucursales', context),
      drawer: const AlaBurgerDrawer(),
      body: Column(
        children: [
          const SizedBox(height: 16),
          // Imagen centrada 200x200 desde GitHub
          PaginaImagen(
            imageUrl:
                'https://raw.githubusercontent.com/fcsc2024/alaburger/main/sucursal.png',
            titulo: 'Nuestras Sucursales',
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: _sucursales.length,
              itemBuilder: (context, index) {
                final s = _sucursales[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2A1000),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                        color: const Color(0xFF8B0000).withOpacity(0.4)),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        const Icon(Icons.store,
                            color: Color(0xFFFF6D00), size: 32),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                s['nombre']!,
                                style: const TextStyle(
                                    color: Color(0xFFFFD54F),
                                    fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 2),
                              Text(s['dir']!,
                                  style: const TextStyle(
                                      color: Colors.white70, fontSize: 12)),
                              Text(s['tel']!,
                                  style: const TextStyle(
                                      color: Colors.white54, fontSize: 12)),
                              Text(s['horario']!,
                                  style: const TextStyle(
                                      color: Color(0xFFFF6D00), fontSize: 11)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: _AlaBurgerBottomBar(currentIndex: 3),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// PÁGINA: CONTACTO
// ══════════════════════════════════════════════════════════════════════════════

class ContactoPage extends StatelessWidget {
  const ContactoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: alaburgerAppBar('Contacto', context),
      drawer: const AlaBurgerDrawer(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 8),
            // Imagen centrada 200x200 desde GitHub
            PaginaImagen(
              imageUrl:
                  'https://raw.githubusercontent.com/fcsc2024/alaburger/main/contacto.png',
              titulo: 'Contáctanos',
            ),
            const SizedBox(height: 24),

            // Datos de contacto
            _ContactoItem(
              icon: Icons.phone,
              titulo: 'Teléfono',
              valor: '(656) 123-4567',
            ),
            const SizedBox(height: 12),
            _ContactoItem(
              icon: Icons.email,
              titulo: 'Correo Electrónico',
              valor: 'info@alaburger.mx',
            ),
            const SizedBox(height: 12),
            _ContactoItem(
              icon: Icons.location_on,
              titulo: 'Dirección Principal',
              valor: 'Av. Insurgentes 245, Cd. Juárez, Chih.',
            ),
            const SizedBox(height: 12),
            _ContactoItem(
              icon: Icons.access_time,
              titulo: 'Horario',
              valor: 'Lunes a Domingo: 11:00 - 23:00',
            ),
            const SizedBox(height: 24),

            // Botón WhatsApp
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Abriendo WhatsApp... 🔥'),
                      backgroundColor: Color(0xFF1B5E20),
                    ),
                  );
                },
                icon: const Icon(Icons.chat),
                label: const Text('WhatsApp: (656) 123-4567'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1B5E20),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Abriendo Instagram... 🔥'),
                      backgroundColor: Color(0xFF8B0000),
                    ),
                  );
                },
                icon: const Icon(Icons.camera_alt),
                label: const Text('@alaburger_oficial'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF8B0000),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _AlaBurgerBottomBar(currentIndex: 0),
    );
  }
}

class _ContactoItem extends StatelessWidget {
  final IconData icon;
  final String titulo;
  final String valor;

  const _ContactoItem({
    required this.icon,
    required this.titulo,
    required this.valor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF2A1000),
        borderRadius: BorderRadius.circular(12),
        border:
            Border.all(color: const Color(0xFF8B0000).withOpacity(0.4)),
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFFFF6D00)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(titulo,
                    style: const TextStyle(
                        color: Color(0xFFFFD54F),
                        fontWeight: FontWeight.bold,
                        fontSize: 13)),
                Text(valor,
                    style: const TextStyle(
                        color: Colors.white70, fontSize: 13)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── BOTTOM NAVIGATION BAR ────────────────────────────────────────────────────

class _AlaBurgerBottomBar extends StatelessWidget {
  final int currentIndex;

  const _AlaBurgerBottomBar({required this.currentIndex});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      backgroundColor: const Color(0xFF1A0A00),
      selectedItemColor: const Color(0xFFFF6D00),
      unselectedItemColor: Colors.white38,
      type: BottomNavigationBarType.fixed,
      onTap: (index) {
        switch (index) {
          case 0:
            Navigator.pushNamed(context, '/');
            break;
          case 1:
            Navigator.pushNamed(context, '/productos');
            break;
          case 2:
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                  content: Text('Carrito próximamente 🔥'),
                  backgroundColor: Color(0xFF8B0000)),
            );
            break;
          case 3:
            Navigator.pushNamed(context, '/sucursales');
            break;
        }
      },
      items: const [
        BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home'),
        BottomNavigationBarItem(
            icon: Icon(Icons.menu_book_outlined),
            activeIcon: Icon(Icons.menu_book),
            label: 'Menú'),
        BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            activeIcon: Icon(Icons.shopping_cart),
            label: 'Carrito'),
        BottomNavigationBarItem(
            icon: Icon(Icons.store_outlined),
            activeIcon: Icon(Icons.store),
            label: 'Sucursales'),
      ],
    );
  }
}