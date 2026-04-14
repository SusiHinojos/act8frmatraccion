import 'package:flutter/material.dart';
import 'guardardatosdiccionario.dart';

class CapturaAtracciones extends StatefulWidget {
  @override
  _CapturaAtraccionesState createState() => _CapturaAtraccionesState();
}

class _CapturaAtraccionesState extends State<CapturaAtracciones> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nombreCtrl = TextEditingController();
  final TextEditingController _capacidadCtrl = TextEditingController();
  final TextEditingController _alturaMinimaCtrl = TextEditingController();

  void _guardar() {
    if (_formKey.currentState!.validate()) {
      String nombre = _nombreCtrl.text;
      int capacidad = int.parse(_capacidadCtrl.text);
      double altura = double.parse(_alturaMinimaCtrl.text);

      GuardarDatosDiccionario.guardar(nombre, capacidad, altura);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('¡Atracción guardada con éxito!',
              style: TextStyle(color: Colors.white)),
          backgroundColor: Colors.deepPurple.shade400,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          behavior: SnackBarBehavior.floating,
        ),
      );

      _nombreCtrl.clear();
      _capacidadCtrl.clear();
      _alturaMinimaCtrl.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Capturar Atracción'),
      ),
      body: Container(
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.purple.shade50, Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Card(
            elevation: 8,
            shadowColor: Colors.deepPurple.withOpacity(0.3),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: Padding(
              padding: const EdgeInsets.all(25.0),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    const Icon(Icons.stadium,
                        size: 50, color: Colors.deepPurple),
                    const SizedBox(height: 10),
                    const Text(
                      'Registro de Atracciones',
                      style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.deepPurple),
                    ),
                    const SizedBox(height: 25),
                    TextFormField(
                      controller: _nombreCtrl,
                      decoration: InputDecoration(
                        labelText: 'Nombre de la atracción',
                        labelStyle: const TextStyle(color: Colors.deepPurple),
                        prefixIcon:
                            const Icon(Icons.edit, color: Colors.deepPurple),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15)),
                        focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: const BorderSide(
                                color: Colors.deepPurple, width: 2)),
                      ),
                      validator: (value) => (value == null || value.isEmpty)
                          ? 'Ingrese un nombre'
                          : null,
                    ),
                    const SizedBox(height: 20),
                    TextFormField(
                      controller: _capacidadCtrl,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: 'Capacidad (personas)',
                        labelStyle: const TextStyle(color: Colors.deepPurple),
                        prefixIcon:
                            const Icon(Icons.people, color: Colors.deepPurple),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15)),
                        focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: const BorderSide(
                                color: Colors.deepPurple, width: 2)),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty)
                          return 'Ingrese capacidad';
                        if (int.tryParse(value) == null)
                          return 'Ingrese un número entero válido';
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),
                    TextFormField(
                      controller: _alturaMinimaCtrl,
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true),
                      decoration: InputDecoration(
                        labelText: 'Altura Mínima (metros)',
                        labelStyle: const TextStyle(color: Colors.deepPurple),
                        prefixIcon:
                            const Icon(Icons.height, color: Colors.deepPurple),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15)),
                        focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: const BorderSide(
                                color: Colors.deepPurple, width: 2)),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty)
                          return 'Ingrese altura mínima';
                        if (double.tryParse(value) == null)
                          return 'Ingrese un número válido';
                        return null;
                      },
                    ),
                    const SizedBox(height: 35),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _guardar,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepPurple,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15)),
                          elevation: 5,
                        ),
                        child: const Text('Guardar Datos',
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
