class Offer {
  final int id;
  final int idProducto;
  final double precioOferta;
  final String fechaExpiracion;
  final int stockOferta;

  Offer({
    required this.id,
    required this.idProducto,
    required this.precioOferta,
    required this.fechaExpiracion,
    required this.stockOferta,
  });

  factory Offer.fromJson(Map<String, dynamic> json) {
    return Offer(
      id: json['id'],
      idProducto: json['idProducto'],
      precioOferta: json['precioOferta'].toDouble(),
      fechaExpiracion: json['fechaExpiracion'],
      stockOferta: json['stockOferta'],
    );
  }
}