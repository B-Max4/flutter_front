import 'package:campo_deportivo/models/model_campos.dart';
import 'package:campo_deportivo/services/service_campos.dart';
import 'package:flutter/material.dart';

class NuevoCampoScreen extends StatefulWidget {
  final ModelCampos? campoExistente;

  const NuevoCampoScreen({super.key, this.campoExistente});

  @override
  State<NuevoCampoScreen> createState() => _NuevoCampoScreenState();
}

class _NuevoCampoScreenState extends State<NuevoCampoScreen> {
  // Controladores para obtener el texto de los campos
  final TextEditingController _propietarioController = TextEditingController();
  final TextEditingController _numeroCampoController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    if (widget.campoExistente != null) {
      _propietarioController.text = widget.campoExistente!.propietario ?? '';
      _numeroCampoController.text = widget.campoExistente!.nombre ?? '';
    }
  }

  @override
  void dispose() {
    // Es buena práctica limpiar los controladores al cerrar la pantalla
    _propietarioController.dispose();
    _numeroCampoController.dispose();
    super.dispose();
  }

  void _guardar() async {
    if (_formKey.currentState!.validate()) {
      try {
        if (widget.campoExistente == null) {
          await createCampo(
            _propietarioController.text,
            _numeroCampoController.text,
          );
        } else {
          await updateCampo(
            widget.campoExistente!.id!,
            _propietarioController.text,
            _numeroCampoController.text,
          );
        }
        // Si llega aquí, es que el status fue 201 (éxito)
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Campo registrado correctamente')),
          );

          // Navegación por rutas: Volver a la lista o pantalla anterior
          Navigator.pop(context);
          // O si quieres ir a una ruta específica:
          // Navigator.pushNamed(context, '/ruta_destino');
        }
      } catch (e) {
        // Si el service lanzó la Exception('Error al crear el campo')
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(e.toString())));
      }
    }
  }
  // Función para guardar el campo

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registro de nuevo campo'),
        backgroundColor: Colors.green, // Opcional: Color temático deportivo
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Datos del Campo Deportivo',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),

              // Campo Propietario
              TextFormField(
                controller: _propietarioController,
                decoration: const InputDecoration(
                  labelText: 'Nombre del Propietario',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor ingresa el nombre';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Campo Número de Campo
              TextFormField(
                controller: _numeroCampoController,
                keyboardType: TextInputType.number, // Teclado numérico
                decoration: const InputDecoration(
                  labelText: 'Número de Campo',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.numbers),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor ingresa el número';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),

              // Botón para Guardar
              ElevatedButton(
                onPressed: () {
                  _guardar();
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
                child: const Text('Guardar Campo'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
