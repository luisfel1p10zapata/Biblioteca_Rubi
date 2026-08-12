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
        actualizarLibro(libros);
        break;

      case "4":
        eliminarLibro(libros);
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

  libros.add({'titulo': titulo, 'autor': autor, 'anio': anio});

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

void actualizarLibro(List<Map<String, dynamic>> libros) {
  if (libros.length == 0) {
    print("No hay libros registrados.");
    return;
  }

  listarLibros(libros);

  print("Ingrese el índice del libro a actualizar:");
  String entradaIndice = stdin.readLineSync()!;
  int? indice = int.tryParse(entradaIndice);

  while (indice == null) {
    print("El índice debe ser un número.");
    print("Ingrese el índice del libro a actualizar:");
    entradaIndice = stdin.readLineSync()!;
    indice = int.tryParse(entradaIndice);
  }

  if (indice >= 0 && indice < libros.length) {
    print("Ingrese el nuevo título:");
    String titulo = stdin.readLineSync()!;

    while (titulo == "") {
      print("El título no puede estar vacío.");
      print("Ingrese el nuevo título:");
      titulo = stdin.readLineSync()!;
    }

    print("Ingrese el nuevo autor:");
    String autor = stdin.readLineSync()!;

    while (autor == "") {
      print("El autor no puede estar vacío.");
      print("Ingrese el nuevo autor:");
      autor = stdin.readLineSync()!;
    }

    print("Ingrese el nuevo año:");
    String entradaAnio = stdin.readLineSync()!;
    int? anio = int.tryParse(entradaAnio);

    while (anio == null) {
      print("El año debe ser un número.");
      print("Ingrese el nuevo año:");
      entradaAnio = stdin.readLineSync()!;
      anio = int.tryParse(entradaAnio);
    }

    libros[indice]['titulo'] = titulo;
    libros[indice]['autor'] = autor;
    libros[indice]['anio'] = anio;

    print("Libro actualizado correctamente.");
  } else {
    print("Índice no válido.");
  }
}

void eliminarLibro(List<Map<String, dynamic>> libros) {
  if (libros.length == 0) {
    print("No hay libros registrados.");
    return;
  }

  listarLibros(libros);

  print("Ingrese el índice del libro a eliminar:");
  String entradaIndice = stdin.readLineSync()!;
  int? indice = int.tryParse(entradaIndice);

  while (indice == null) {
    print("El índice debe ser un número.");
    print("Ingrese el índice del libro a eliminar:");
    entradaIndice = stdin.readLineSync()!;
    indice = int.tryParse(entradaIndice);
  }

  if (indice >= 0 && indice < libros.length) {
    libros.removeAt(indice);
    print("Libro eliminado correctamente.");
  } else {
    print("Índice no válido.");
  }
}
