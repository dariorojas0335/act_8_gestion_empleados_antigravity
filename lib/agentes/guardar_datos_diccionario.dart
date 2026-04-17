import '../datos/diccionario_empleado.dart';
import '../modelos/clase_empleado.dart';

class GuardarDatosDiccionario {
  final DiccionarioEmpleado _diccionario = DiccionarioEmpleado();

  bool guardarEmpleado({
    required String nombre,
    required String puesto,
    required double salario,
  }) {
    try {
      if (nombre.isEmpty || puesto.isEmpty || salario <= 0) {
        return false;
      }

      final nuevoEmpleado = Empleado(
        id: _diccionario.siguienteId,
        nombre: nombre.trim(),
        puesto: puesto.trim(),
        salario: salario,
      );

      _diccionario.agregarEmpleado(nuevoEmpleado);
      return true;
    } catch (e) {
      return false;
    }
  }

  Map<int, Empleado> obtenerDiccionario() {
    return _diccionario.datosEmpleado;
  }

  List<Empleado> obtenerTodosLosEmpleados() {
    return _diccionario.obtenerTodosLosEmpleados();
  }
}
