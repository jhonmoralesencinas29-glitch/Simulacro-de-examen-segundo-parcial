import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tienda de Plantas',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green,),
        useMaterial3: true,
      ),
      home: const CatalogoPlantasPage(),
    );
  }
}

class Planta {
  final String nombre;
  final double precio;
  final String imagenUrl;
  final bool disponible;

  Planta({
    required this.nombre,
    required this.precio,
    required this.imagenUrl,
    required this.disponible,
  });
}

class CatalogoPlantasPage extends StatefulWidget {
  const CatalogoPlantasPage({super.key});

  @override
  State<CatalogoPlantasPage> createState() => _CatalogoPlantasPageState();
}

class _CatalogoPlantasPageState extends State<CatalogoPlantasPage> {

  final List<Planta> _plantas = [
    Planta(
      nombre: 'Rosas',
      precio: 35,
      imagenUrl: 'data:image/jpeg;base64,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',
      disponible: true,
    ),
    Planta(
      nombre: 'Hortensias',
      precio: 40,
      imagenUrl: 'data:image/jpeg;base64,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',
      disponible: true,
    ),
    Planta(
      nombre: 'Buganvilla',
      precio: 60,
      imagenUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRRhZFPjRcJ02ft0SFrn16vMo_vpPA-Fy-ULRPG_ygjbg&s=10',
      disponible: false,
    ),
    Planta(
      nombre: 'Girasol',
      precio: 20,
      imagenUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSICelO66oV9kwJGVGhAFJpMxYkCf0zR2sgMElLDjKohg&s=10',
      disponible: false,
    ),
  ];

  final TextEditingController _nombreController = TextEditingController();
  final TextEditingController _precioController = TextEditingController();
  bool _disponibleSeleccionado = true;

  void _abrirFormularioAgregar() {
    _nombreController.clear();
    _precioController.clear();
    _disponibleSeleccionado = true;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Agregar Nueva Planta'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: _nombreController,
                      decoration: const InputDecoration(
                        labelText: 'Nombre',
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _precioController,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      decoration: const InputDecoration(
                        labelText: 'Precio',
                      ),
                    ),
                    const SizedBox(height: 12),
                    SwitchListTile(
                      title: const Text('Disponible'),
                      value: _disponibleSeleccionado,
                      onChanged: (bool value) {
                        setDialogState(() {
                          _disponibleSeleccionado = value;
                        });
                      },
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancelar'),
                ),
                ElevatedButton(
                  onPressed: () {
                    final String nombre = _nombreController.text.trim();
                    final double? precio = double.tryParse(_precioController.text);

                    if (nombre.isNotEmpty && precio != null) {
                      setState(() {
                        _plantas.add(
                          Planta(
                            nombre: nombre,
                            precio: precio,
                            imagenUrl: 'https://picsum.photos',
                            disponible: _disponibleSeleccionado,
                          ),
                        );
                      });
                      Navigator.pop(context);
                    }
                  },
                  child: const Text('Guardar'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E1E1E),
      appBar: AppBar(
        title: const Text('TIENDA DE PLANTAS'),
        centerTitle: true,
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: _plantas.length,
        itemBuilder: (context, index) {
          final planta = _plantas[index];
          return Card(
            color: const color(0xFF2A2A2A),
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      planta.imagenUrl,
                      width: 80,
                      height: 80,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 80,
                          height: 80,
                          color: Colors.grey[300],
                          child: const Icon(Icons.broken_image, color: Colors.grey),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          planta.nombre,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Bs. ${planta.precio.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.grey,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                          decoration: BoxDecoration(
                            color: planta.disponible ? Colors.green : Colors.red,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            planta.disponible ? 'Disponible' : 'Agotado',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _abrirFormularioAgregar,
        backgroundColor: Colors.green,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _precioController.dispose();
    super.dispose();
  }
}
