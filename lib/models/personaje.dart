class Personaje {
  final int id;
  final String nombre;
  final String raza;
  final String genero;
  final String ki;
  final String maxKi;
  final String imagen;
  final String descripcion;
  final String afiliacion;

  Personaje({
    required this.id,
    required this.nombre,
    required this.raza,
    required this.genero,
    required this.ki,
    required this.maxKi,
    required this.imagen,
    required this.descripcion,
    required this.afiliacion,
  });

  factory Personaje.fromJson(Map<String, dynamic> json) {
    return Personaje(
      id: json['id'] as int,
      nombre: json['name'] ?? '',
      raza: json['race'] ?? '',
      genero: json['gender'] ?? '',
      ki: json['ki'] ?? '',
      maxKi: json['maxKi'] ?? '',
      imagen: json['image'] ?? '',
      descripcion: json['description'] ?? '',
      afiliacion: json['affiliation'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': nombre,
      'race': raza,
      'gender': genero,
      'ki': ki,
      'maxKi': maxKi,
      'image': imagen,
      'description': descripcion,
      'affiliation': afiliacion,
    };
  }

  String get nombreFormateado {
    if (nombre.isEmpty) return nombre;

    return nombre[0].toUpperCase() + nombre.substring(1).toLowerCase();
  }
}
