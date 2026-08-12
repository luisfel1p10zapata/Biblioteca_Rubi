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
        agregarLibro(libros);
        break;

      case "2":
        listarLibros(libros);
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


void agregarLibro(List<Map<String, dynamic>> libros) {
  print("Ingrese el título:");
  String titulo = stdin.readLineSync()!;

  while (titulo == "") {
    print("El título no puede estar vacío.");
    print("Ingrese el título:");
    titulo = stdin.readLineSync()!;
  }

  print("Ingrese el autor:");
  String autor = stdin.readLineSync()!;

  while (autor == "") {
    print("El autor no puede estar vacío.");
    print("Ingrese el autor:");
    autor = stdin.readLineSync()!;
  }

  print("Ingrese el año:");
  String entradaAnio = stdin.readLineSync()!;
  int? anio = int.tryParse(entradaAnio);

  while (anio == null) {
    print("El año debe ser un número.");
    print("Ingrese el año:");
    entradaAnio = stdin.readLineSync()!;
    anio = int.tryParse(entradaAnio);
  }

  libros.add({
    'titulo': titulo,
    'autor': autor,
    'anio': anio
  });

  print("Libro agregado correctamente.");
}

void listarLibros(List<Map<String, dynamic>> libros) {
  if (libros.length == 0) {
    print("No hay libros registrados.");
  } else {
    print("===== LIBROS =====");

    for (int i = 0; i < libros.length; i++) {
      print("Índice: $i");
      print("Título: ${libros[i]['titulo']}");
      print("Autor: ${libros[i]['autor']}");
      print("Año: ${libros[i]['anio']}");
      print("");
    }
  }
}