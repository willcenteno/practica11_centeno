
class Pais {
  final String nombre;
  final String nombreOficial;
  final String bandera;
  final String codigo;
  final List<String> capitales;
  final String region;
  final int poblacion;

  const Pais({
    required this.nombre,
    required this.nombreOficial,
    required this.bandera,
    required this.codigo,
    required this.capitales,
    required this.region,
    required this.poblacion,
  });

  factory Pais.fromJson(Map<String, dynamic> json) {

    final nombres = json['names'] ?? {};
    final codigos = json['codes'] ?? {};
    final banderaJson = json['flag'] ?? {};
    final capitalJson = json['capitals'] ?? [];

    return Pais(
      nombre: nombres['common'] ?? 'No disponible',

      nombreOficial: nombres['official'] ?? 'No disponible',

      bandera: banderaJson['url_png'] ??
          banderaJson['url_svg'] ??
          '',

      codigo: codigos['alpha_2'] ?? 'No disponible',

      capitales: capitalJson is List
          ? capitalJson
              .map((capital) => capital['name'].toString())
              .toList()
          : [],

      region: json['region'] ?? 'No disponible',

      poblacion: (json['population'] as num?)?.toInt() ?? 0,
    );
  }
}
