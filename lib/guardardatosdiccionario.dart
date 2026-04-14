import 'claseatraccion.dart';
import 'diccionarioatraccion.dart';

class GuardarDatosDiccionario {
  static void guardar(String nombre, int capacidad, double alturaMinima) {
    Atraccion nuevaAtraccion = Atraccion(
      id: siguienteId,
      nombre: nombre,
      capacidad: capacidad,
      alturaMinima: alturaMinima,
    );

    datosatraccion[siguienteId] = nuevaAtraccion;
    siguienteId++;
  }
}
