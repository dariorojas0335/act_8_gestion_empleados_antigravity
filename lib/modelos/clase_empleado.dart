class Empleado {
  final int id;
  final String nombre;
  final String puesto;
  final double salario;

  Empleado({
    required this.id,
    required this.nombre,
    required this.puesto,
    required this.salario,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'puesto': puesto,
      'salario': salario,
    };
  }

  factory Empleado.fromMap(Map<String, dynamic> map) {
    return Empleado(
      id: map['id'],
      nombre: map['nombre'],
      puesto: map['puesto'],
      salario: map['salario'],
    );
  }

  @override
  String toString() {
    return 'Empleado(id: $id, nombre: $nombre, puesto: $puesto, salario: \$${salario.toStringAsFixed(2)})';
  }
}