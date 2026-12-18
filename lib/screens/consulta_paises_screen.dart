import 'package:flutter/material.dart';
import '../models/pais.dart';
import '../services/pais_service.dart';

class ConsultaPaisesScreen extends StatefulWidget {
  const ConsultaPaisesScreen({super.key});

  @override
  State<ConsultaPaisesScreen> createState() => _ConsultaPaisesScreenState();
}

class _ConsultaPaisesScreenState extends State<ConsultaPaisesScreen> {
  final PaisService _servicio = PaisService();
  final TextEditingController _busqueda = TextEditingController();
  List<Pais> _paises = [];
  bool _cargando = false;
  String? _error;
  Pais? _paisSeleccionado;

  @override
  void initState() {
    super.initState();
    _consultarPaises();
  }

  @override
  void dispose() {
    _busqueda.dispose();
    super.dispose();
  }

  Future<void> _consultarPaises() async {
    setState(() {
      _cargando = true;
      _error = null;
    });
    try {
      final resultado = await _servicio.obtenerPaises();
      if (!mounted) return;
      setState(() {
        _paises = resultado;
        _cargando = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = 'No se pudieron consultar los países. Verifica tu conexión, el endpoint y la API Key. Detalle: $e';
        _cargando = false;
      });
    }
  }

  List<Pais> get _paisesFiltrados {
    final texto = _busqueda.text.trim().toLowerCase();
    if (texto.isEmpty) return _paises;
    return _paises.where((pais) =>
      pais.nombre.toLowerCase().contains(texto) ||
      pais.nombreOficial.toLowerCase().contains(texto)
    ).toList();
  }

  String _formatearPoblacion(int cantidad) =>
      cantidad.toString().replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (m) => ',');

  @override
  Widget build(BuildContext context) {
    final resultados = _paisesFiltrados;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Consulta de países'),
        centerTitle: true,
        actions: [IconButton(onPressed: _consultarPaises, icon: const Icon(Icons.refresh), tooltip: 'Actualizar')],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _busqueda,
              onChanged: (_) => setState(() => _paisSeleccionado = null),
              decoration: InputDecoration(
                labelText: 'Buscar país',
                hintText: 'Ejemplo: Perú',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  onPressed: () { _busqueda.clear(); setState(() => _paisSeleccionado = null); },
                  icon: const Icon(Icons.clear),
                ),
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            if (_cargando) const LinearProgressIndicator(),
            if (_error != null) ...[
              Text(_error!, style: const TextStyle(color: Colors.red)),
              const SizedBox(height: 8),
              FilledButton.icon(onPressed: _consultarPaises, icon: const Icon(Icons.refresh), label: const Text('Reintentar')),
            ],
            if (!_cargando && _error == null && resultados.isEmpty)
              const Padding(padding: EdgeInsets.all(20), child: Text('No se encontraron países con ese nombre.')),
            if (_paisSeleccionado != null) _detallePais(_paisSeleccionado!),
            if (_paisSeleccionado == null)
              Expanded(
                child: ListView.separated(
                  itemCount: resultados.length,
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemBuilder: (context, index) {
                    final pais = resultados[index];
                    return ListTile(
                      leading: pais.bandera.isEmpty
                          ? const Icon(Icons.flag)
                          : Image.network(pais.bandera, width: 48, errorBuilder: (_, __, ___) => const Icon(Icons.flag)),
                      title: Text(pais.nombre),
                      subtitle: Text(pais.region),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => setState(() => _paisSeleccionado = pais),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _detallePais(Pais pais) {
    return Expanded(
      child: ListView(
        children: [
          Align(alignment: Alignment.centerLeft, child: TextButton.icon(
            onPressed: () => setState(() => _paisSeleccionado = null),
            icon: const Icon(Icons.arrow_back), label: const Text('Volver a resultados'),
          )),
          if (pais.bandera.isNotEmpty)
            Center(child: Image.network(pais.bandera, height: 130, errorBuilder: (_, __, ___) => const Icon(Icons.flag, size: 80))),
          const SizedBox(height: 12),
          Text(pais.nombre, textAlign: TextAlign.center, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 16),
          _dato('Nombre oficial', pais.nombreOficial),
          _dato('Código del país', pais.codigo),
          _dato('Capital', pais.capitales.isEmpty ? 'No disponible' : pais.capitales.join(', ')),
          _dato('Región o continente', pais.region),
          _dato('Población', _formatearPoblacion(pais.poblacion)),
        ],
      ),
    );
  }

  Widget _dato(String etiqueta, String valor) => Card(
    child: ListTile(title: Text(etiqueta, style: const TextStyle(fontWeight: FontWeight.bold)), subtitle: Text(valor)),
  );
}
