import 'dart:io';

void main() {
  List<Map<String, dynamic>> libros = [];

  bool continuar = true;

  while (continuar) {
    print("===== BIBLIOTECA =====");
    print("1. Agregar libro");
    print("2. Listar libros");
    print("3. Actualizar libro");
    print("4. Eliminar libro");
    print("5. Salir");

    String opcion = stdin.readLineSync()!;

    switch (opcion) {
      case "1":
        // Agregar libro
        break;

      case "2":
        // Listar libros
        break;

      case "3":
        // Actualizar libro
        break;

      case "4":
        // Eliminar libro
        break;

      case "5":
        continuar = false;
        print("Programa finalizado.");
        break;

      default:
        print("Opción no válida.");
    }
  }
}