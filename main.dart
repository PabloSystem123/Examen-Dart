import 'dart:io';

void main() {
  List<Map<String, dynamic>> productos = [];
  bool continuar = true;
  
  print('=== GESTIÓN DE PRODUCTOS PABLO ===\n');
  
  while (continuar) {
    print('--- MENÚ PRINCIPAL ---');
    print('1. Agregar producto');
    print('2. Listar productos');
    print('3. Actualizar producto');
    print('4. Eliminar producto');
    print('5. Salir');
    
    stdout.write('\nSeleccione una opción: ');
    String? opcion = stdin.readLineSync();
    
    switch (opcion) {
      case '1':
        agregarProducto(productos);
        break;
        
      case '2':
        listarProductos(productos);
        break;
        
      case '3':
        actualizarProducto(productos);
        break;
        
      case '4':
        eliminarProducto(productos);
        break;
        
      case '5':
        print('\n Hasta luego, ¡gracias por usar el sistema de gestión de productos!\n');
        continuar = false;
        break;
        
      default:
        print('\nOpción inválida. Por favor, seleccione una opción del 1 al 5.\n');
    }
  }
}

void agregarProducto(List<Map<String, dynamic>> productos) {
  print('\n--- AGREGAR NUEVO PRODUCTO ---');
  
  String nombre;
  do {
    stdout.write('Nombre del producto: ');
    nombre = stdin.readLineSync() ?? '';
    if (nombre.trim().isEmpty) {
      print('Error: El nombre no puede estar vacío. Intente de nuevo.');
    }
  } while (nombre.trim().isEmpty);
  
  double precio;
  do {
    stdout.write('Precio: ');
    String? precioStr = stdin.readLineSync();
    try {
      precio = double.parse(precioStr!);
      if (precio < 0) {
        print('Error: El precio debe ser mayor o igual a 0. Intente de nuevo.');
      } else {
        break;
      }
    } catch (e) {
      print('Error: Por favor ingrese un número válido para el precio. Intente de nuevo.');
    }
  } while (true);
  
  int cantidad;
  do {
    stdout.write('Cantidad disponible: ');
    String? cantidadStr = stdin.readLineSync();
    try {
      cantidad = int.parse(cantidadStr!);
      if (cantidad < 0) {
        print('Error: La cantidad debe ser mayor o igual a 0. Intente de nuevo.');
      } else {
        break;
      }
    } catch (e) {
      print('Error: Por favor ingrese un número entero válido para la cantidad. Intente de nuevo.');
    }
  } while (true);
  
  Map<String, dynamic> nuevoProducto = {
    'nombre': nombre.trim(),
    'precio': precio,
    'cantidad': cantidad
  };
  
  productos.add(nuevoProducto);
  print('\n¡Producto agregado exitosamente!\n');
}

void listarProductos(List<Map<String, dynamic>> productos) {
  print('\n--- LISTA DE PRODUCTOS ---');
  
  if (productos.isEmpty) {
    print('No hay productos registrados.\n');
    return;
  }
  
  print('N°\tNombre\t\tPrecio\t\tCantidad');
  print('------------------------------------------------');
  
  for (int i = 0; i < productos.length; i++) {
    var producto = productos[i];
    print('${i + 1}\t${producto['nombre']}\t\t\$${producto['precio'].toStringAsFixed(2)}\t\t${producto['cantidad']}');
  }
  print('');
}

void actualizarProducto(List<Map<String, dynamic>> productos) {
  print('\n--- ACTUALIZAR PRODUCTO ---');
  
  if (productos.isEmpty) {
    print('No hay productos para actualizar.\n');
    return;
  }
  
  listarProductos(productos);
  
  int indice;
  do {
    stdout.write('Ingrese el número del producto a actualizar: ');
    String? indiceStr = stdin.readLineSync();
    try {
      indice = int.parse(indiceStr!);
      if (indice < 1 || indice > productos.length) {
        print('Error: Número de producto inválido. Intente de nuevo.');
      } else {
        break;
      }
    } catch (e) {
      print('Error: Por favor ingrese un número válido. Intente de nuevo.');
    }
  } while (true);
  
  int indiceReal = indice - 1;
  var producto = productos[indiceReal];
  
  print('\nProducto seleccionado: ${producto['nombre']}');
  print('Presione ENTER para mantener el valor actual o ingrese un nuevo valor.');
  
  stdout.write('Nuevo nombre [${producto['nombre']}]: ');
  String? nuevoNombre = stdin.readLineSync();
  if (nuevoNombre != null && nuevoNombre.trim().isNotEmpty) {
    producto['nombre'] = nuevoNombre.trim();
  }
  
  stdout.write('Nuevo precio [${producto['precio']}]: ');
  String? nuevoPrecioStr = stdin.readLineSync();
  if (nuevoPrecioStr != null && nuevoPrecioStr.trim().isNotEmpty) {
    try {
      double nuevoPrecio = double.parse(nuevoPrecioStr);
      if (nuevoPrecio >= 0) {
        producto['precio'] = nuevoPrecio;
      } else {
        print('Precio inválido, se mantiene el valor actual.');
      }
    } catch (e) {
      print('Precio inválido, se mantiene el valor actual.');
    }
  }
  
  stdout.write('Nueva cantidad [${producto['cantidad']}]: ');
  String? nuevaCantidadStr = stdin.readLineSync();
  if (nuevaCantidadStr != null && nuevaCantidadStr.trim().isNotEmpty) {
    try {
      int nuevaCantidad = int.parse(nuevaCantidadStr);
      if (nuevaCantidad >= 0) {
        producto['cantidad'] = nuevaCantidad;
      } else {
        print('Cantidad inválida, se mantiene el valor actual.');
      }
    } catch (e) {
      print('Cantidad inválida, se mantiene el valor actual.');
    }
  }
  
  print('\n¡Producto actualizado exitosamente!\n');
}

void eliminarProducto(List<Map<String, dynamic>> productos) {
  print('\n--- ELIMINAR PRODUCTO ---');
  
  if (productos.isEmpty) {
    print('No hay productos para eliminar.\n');
    return;
  }
  
  listarProductos(productos);
  
  int indice;
  do {
    stdout.write('Ingrese el número del producto a eliminar: ');
    String? indiceStr = stdin.readLineSync();
    try {
      indice = int.parse(indiceStr!);
      if (indice < 1 || indice > productos.length) {
        print('Error: Número de producto inválido. Intente de nuevo.');
      } else {
        break;
      }
    } catch (e) {
      print('Error: Por favor ingrese un número válido. Intente de nuevo.');
    }
  } while (true);
  
  int indiceReal = indice - 1;
  var productoEliminado = productos.removeAt(indiceReal);
  
  print('\n¡Producto "${productoEliminado['nombre']}" eliminado exitosamente!\n');
}
