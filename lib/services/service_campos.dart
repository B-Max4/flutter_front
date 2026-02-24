import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/model_campos.dart';

Future<List<ModelCampos>> fetchCampos() async {
  final response = await http.get(Uri.parse('http://10.0.2.2:8080/campos'));

  if (response.statusCode == 200) {
    final List<dynamic> data = jsonDecode(response.body);
    return data.map((json) => ModelCampos.fromJson(json)).toList();
  } else {
    throw Exception('Error en la carga de campos');
  }
}

//Registro de un nuevo campo

Future<void> createCampo(String propietario, String nombre) async {
  try {
    final response = await http.post(
      Uri.parse('http://10.0.2.2:8080/campos'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(
        ModelCampos(propietario: propietario, nombre: nombre).toJson(),
      ),
    );

    if (response.statusCode == 201 || response.statusCode == 200) {
      return;
    } else {
      throw Exception(
        'Error al crear el campo. Código: ${response.statusCode}',
      );
    }
  } catch (e) {
    throw Exception('Error al crear el campo: $e');
  }
}

// Eliminar un campo por ID
Future<void> deleteCampo(int id) async {
  try {
    final response = await http.delete(
      Uri.parse('http://10.0.2.2:8080/campos/$id'),
    );

    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception('Error al eliminar el campo');
    }
  } catch (e) {
    throw Exception('Error en la conexión para eliminar: $e');
  }
}

// Actualizar un campo existente
Future<void> updateCampo(int id, String propietario, String nombre) async {
  try {
    final response = await http.put(
      Uri.parse('http://10.0.2.2:8080/campos/$id'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(
        ModelCampos(id: id, propietario: propietario, nombre: nombre).toJson(),
      ),
    );

    if (response.statusCode != 200) {
      throw Exception('Error al actualizar el campo');
    }
  } catch (e) {
    throw Exception('Error en la conexión para actualizar: $e');
  }
}
