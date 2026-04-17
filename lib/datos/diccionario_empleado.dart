import '../modelos/clase_empleado.dart';

class DiccionarioEmpleado {
  static final DiccionarioEmpleado _instancia = DiccionarioEmpleado._interno();

  factory DiccionarioEmpleado() {
    return _instancia;
  }

  DiccionarioEmpleado._interno();

  Map<int, Empleado> datosEmpleado = {};
  int _ultimoId = 0;

  int get siguienteId {
    _ultimoId++;
    return _ultimoId;
  }

  void agregarEmpleado(Empleado empleado) {
    datosEmpleado[empleado.id] = empleado;
  }

  List<Empleado> obtenerTodosLosEmpleados() {
    return datosEmpleado.values.toList();
  }

  void limpiar() {
    datosEmpleado.clear();
    _ultimoId = 0;
  }
}
