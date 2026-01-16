class RideModel {
  final String price;
  final String distance;
  final String pickup;
  final String? stop;
  final String drop;

  RideModel({
    required this.price,
    required this.distance,
    required this.pickup,
    this.stop,
    required this.drop,
  });

  factory RideModel.fromJson(Map<String, dynamic> json) {
    return RideModel(
      price: json['price'],
      distance: json['distance'],
      pickup: json['pickup'],
      stop: json['stop'],
      drop: json['drop'],
    );
  }
}
