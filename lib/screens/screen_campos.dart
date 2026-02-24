import 'package:campo_deportivo/models/model_campos.dart';
import 'package:campo_deportivo/screens/screen_nuevocampo.dart';
import 'package:campo_deportivo/services/service_campos.dart';
import 'package:flutter/material.dart';

class ListaCamposScreen extends StatefulWidget {
  const ListaCamposScreen({super.key});

  @override
  State<ListaCamposScreen> createState() => _ListaCamposScreenState();
}

class _ListaCamposScreenState extends State<ListaCamposScreen> {
  final ModelCampos _service = ModelCampos();
  List<ModelCampos> _campos = [];

  @override
  void initState() {
    super.initState();
    _cargarCampos();
  }

  void _cargarCampos() async {
    print("recargando datos ...");
    final campos = await fetchCampos();
    setState(() {
      _campos = campos;
      print("datos cargados ...");
    });
  }

  void _editarCampo(ModelCampos campo) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => NuevoCampoScreen(campoExistente: campo),
      ),
    );
    _cargarCampos(); // Se ejecuta al volver de la pantalla
  }

  void _confirmarEliminar(ModelCampos campo) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirmar eliminación'),
        content: Text(
          '¿Estás seguro de eliminar el campo de ${campo.propietario}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () async {
              Navigator.pop(context); // Cierra el diálogo
              try {
                await deleteCampo(
                  campo.id!,
                ); // Asegúrate que tu modelo tenga el campo 'id'
                _cargarCampos(); // Recarga la lista automáticamente
              } catch (e) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(e.toString())));
              }
            },
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: ThemeData(
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: const Color(0xFFF1F8E9),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1B5E20),
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 4,
        ),
      ),
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Registro campos deportivos',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        drawer: Drawer(
          // Aquí va tu menú lateral
          // 🌿 MENÚ LATERAL
          child: Column(
            children: [
              const DrawerHeader(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF2E7D32), Color(0xFF1B5E20)],
                  ),
                ),
                child: Align(
                  alignment: Alignment.bottomLeft,
                  child: Text(
                    'Menú Principal',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              ListTile(
                leading: const Icon(Icons.list, color: Colors.green),
                title: const Text('Lista de campos'),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ListaCamposScreen(),
                    ),
                  );
                },
              ),

              ListTile(
                leading: const Icon(Icons.settings, color: Colors.green),
                title: const Text('Registro de nuevo campo '),
                onTap: () async {
                  Navigator.pop(context);
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const NuevoCampoScreen(),
                    ),
                  );
                  print("screen lista de campos, recargando ...");
                  _cargarCampos();
                },
              ),
            ],
          ),
        ),
        body: _campos.isEmpty
            ? const Center(
                child: CircularProgressIndicator(color: Colors.green),
              )
            : ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: _campos.length,
                itemBuilder: (context, index) {
                  final campo = _campos[index];
                  return Card(
                    elevation: 4,
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(16),
                      leading: const CircleAvatar(
                        backgroundColor: Color(0xFF2E7D32),
                        child: Icon(Icons.inventory, color: Colors.white),
                      ),
                      title: Text(
                        campo.nombre ?? '',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),

                      // trailing: Text(
                      //   '${campo.propietario ?? 0}',
                      //   style: const TextStyle(
                      //     color: Color(0xFF1B5E20),
                      //     fontWeight: FontWeight.bold,
                      //     fontSize: 16,
                      //   ),
                      // ),
                      subtitle: Text('Prop: ${campo.propietario}'),

                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit, color: Colors.blue),
                            onPressed: () => _editarCampo(campo),
                          ),
                          IconButton(
                            icon: const Icon(
                              Icons.delete,
                              color: Colors.redAccent,
                            ),
                            onPressed: () => _confirmarEliminar(campo),
                          ),
                        ],
                      ),

                      // icon: const Icon(Icons.delete, color: Colors.redAccent),
                      // onPressed: () => _confirmarEliminar(campo),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
