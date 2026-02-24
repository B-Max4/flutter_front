class ModelCampos {
  int? id;
  String? nombre;
  String? propietario;

  ModelCampos({this.id, this.nombre, this.propietario});

  factory ModelCampos.fromJson(Map<String, dynamic> json) {
    return ModelCampos(
      id: json['id'],
      nombre: json['nombre'],
      propietario: json['propietario'],
    );
  }
  Map<String, dynamic> toJson() {
    return { 'nombre': nombre, 'propietario': propietario};
  }
}
