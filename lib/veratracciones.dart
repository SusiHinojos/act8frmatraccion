import 'package:flutter/material.dart';
import 'claseatraccion.dart';
import 'diccionarioatraccion.dart';

class VerAtracciones extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    List<Atraccion> lista = datosatraccion.values.toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ver Atracciones'),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.purple.shade50, Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: lista.isEmpty
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.inventory_2_outlined,
                        size: 80, color: Colors.purple.shade200),
                    const SizedBox(height: 20),
                    Text(
                      'No hay atracciones registradas.',
                      style: TextStyle(
                          fontSize: 18,
                          color: Colors.purple.shade400,
                          fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              )
            : ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: lista.length,
                itemBuilder: (context, index) {
                  Atraccion atraccion = lista[index];
                  return Card(
                    elevation: 4,
                    shadowColor: Colors.deepPurple.withOpacity(0.2),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15)),
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 10),
                      leading: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.purpleAccent.withOpacity(0.2),
                          shape: BoxShape.circle,
                        ),
                        child: Text('${atraccion.id}',
                            style: const TextStyle(
                                color: Colors.deepPurple,
                                fontWeight: FontWeight.bold,
                                fontSize: 18)),
                      ),
                      title: Text(atraccion.nombre,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              color: Colors.deepPurple)),
                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: Row(
                          children: [
                            const Icon(Icons.people,
                                size: 16, color: Colors.purpleAccent),
                            const SizedBox(width: 4),
                            Text('${atraccion.capacidad}',
                                style: TextStyle(color: Colors.grey.shade700)),
                            const SizedBox(width: 15),
                            const Icon(Icons.height,
                                size: 16, color: Colors.purpleAccent),
                            const SizedBox(width: 4),
                            Text('${atraccion.alturaMinima}m',
                                style: TextStyle(color: Colors.grey.shade700)),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
