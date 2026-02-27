import 'package:flutter/material.dart';

class TabsScreen extends StatefulWidget {
  const TabsScreen({super.key});

  @override
  State<TabsScreen> createState() => _TabsScreenState();
}

class _TabsScreenState extends State<TabsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  
  // Lista de colores para las pestañas
  final List<Color> colores = [
    Colors.red, Colors.orange, Colors.yellow, Colors.green, Colors.blue,
    Colors.indigo, Colors.purple, Colors.pink, Colors.teal, Colors.cyan,
  ];
  
  // Lista de títulos para las pestañas
  final List<String> titulos = [
    'Inicio', 'Buscar', 'Perfil', 'Ajustes', 'Favoritos',
    'Historial', 'Noticias', 'Videos', 'Música', 'Contacto'
  ];
  
  // Lista de iconos para las pestañas
  final List<IconData> iconos = [
    Icons.home, Icons.search, Icons.person, Icons.settings, Icons.favorite,
    Icons.history, Icons.newspaper, Icons.videocam, Icons.music_note, Icons.contact_mail
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 10, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TabBar Desplazable - 10 Pestañas'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        bottom: TabBar(
          controller: _tabController,
          // isScrollable: true permite desplazamiento horizontal
          isScrollable: true,
          tabs: List.generate(10, (index) {
            return Tab(
              icon: Icon(iconos[index]),
              text: titulos[index],
            );
          }),
          indicatorColor: Colors.white,
          indicatorWeight: 3,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: List.generate(10, (index) {
          return Container(
            color: colores[index].withOpacity(0.1),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    iconos[index],
                    size: 100,
                    color: colores[index],
                  ),
                  const SizedBox(height: 20),
                  Text(
                    titulos[index],
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: colores[index],
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Esta es la pestaña #${index + 1}',
                    style: const TextStyle(fontSize: 18),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: colores[index].withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      'Contenido específico de ${titulos[index]}',
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}