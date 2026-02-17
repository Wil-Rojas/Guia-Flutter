import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Título principal
                const Text(
                  'Plantas Medicinales',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Descubre sus beneficios',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 24),

                // Tarjeta 1 - Manzanilla
                const PlantsCard(
                  title: 'Manzanilla',
                  species: 'Matricaria chamomilla',
                  description: 'Ideal para problemas digestivos y relajación',
                  imageUrl: 'https://images.unsplash.com/photo-1587234865873-d6b5806b1e3d?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=80',
                  color: Colors.amber,
                ),
                const SizedBox(height: 16),

                // Tarjeta 2 - Menta
                const PlantsCard(
                  title: 'Menta',
                  species: 'Mentha piperita',
                  description: 'Alivia dolores de cabeza y problemas respiratorios',
                  imageUrl: 'https://images.unsplash.com/photo-1628557044797-f21a177c37ec?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=80',
                  color: Colors.green,
                ),
                const SizedBox(height: 16),

                // Tarjeta 3 - Aloe Vera
                const PlantsCard(
                  title: 'Aloe Vera',
                  species: 'Aloe barbadensis',
                  description: 'Propiedades cicatrizantes e hidratantes',
                  imageUrl: 'https://images.unsplash.com/photo-1598875706250-21faaf804361?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=80',
                  color: Colors.teal,
                ),
                const SizedBox(height: 16),

                // Tarjeta 4 - Romero
                const PlantsCard(
                  title: 'Romero',
                  species: 'Rosmarinus officinalis',
                  description: 'Mejora la memoria y estimula la circulación',
                  imageUrl: 'https://images.unsplash.com/photo-1610878181827-3fcddc2a8b43?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=80',
                  color: Colors.lightGreen,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Widget personalizado para las tarjetas (PlantsCart como menciona la guía)
class PlantsCard extends StatelessWidget {
  final String title;
  final String species;
  final String description;
  final String imageUrl;
  final Color color;

  const PlantsCard({
    super.key,
    required this.title,
    required this.species,
    required this.description,
    required this.imageUrl,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Imagen de la planta
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(15),
              topRight: Radius.circular(15),
            ),
            child: Image.network(
              imageUrl,
              height: 150,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 150,
                  color: color.withOpacity(0.3),
                  child: Center(
                    child: Icon(
                      Icons.image_not_supported,
                      size: 50,
                      color: color,
                    ),
                  ),
                );
              },
            ),
          ),
          
          // Contenido de la tarjeta
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Título y especie
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: color,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: color.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '★ 4.5',
                        style: TextStyle(
                          color: color,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4), // Espaciado de 4px entre título y especie
                Text(
                  species,
                  style: TextStyle(
                    fontSize: 14,
                    fontStyle: FontStyle.italic,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 8), // Espaciado de 8px
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 12),
                
                // Botón de acción
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () {},
                      style: TextButton.styleFrom(
                        foregroundColor: color,
                      ),
                      child: const Text('Ver más'),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: color,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text('Beneficios'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}