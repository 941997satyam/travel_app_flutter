// class RideModel {
//   final String type;
//   final String price;
//   final String pickup;
//   final String drop;
//   final String distance;
//   final String time;
//   final double lat;
//   final double lng;
//
//   RideModel({
//     required this.type,
//     required this.price,
//     required this.pickup,
//     required this.drop,
//     required this.distance,
//     required this.time,
//     required this.lat,
//     required this.lng,
//   });
// }
// class RideModel {
//   final String type;
//   final String price;
//   final String pickup;
//   final String drop;
//   final String distance;
//   final String time;
//   final double lat;
//   final double lng;
//
//   // 🔥 ADD THESE
//   // final int items;
//   // final String weight;
//   // final String schedule;
//   final int? items;
//   final String? weight;
//   final String? schedule;
//
//   RideModel({
//     required this.type,
//     required this.price,
//     required this.pickup,
//     required this.drop,
//     required this.distance,
//     required this.time,
//     required this.lat,
//     required this.lng,
//     required this.items,
//     required this.weight,
//     required this.schedule,
//     this.items,
//     this.weight,
//     this.schedule,
//
//     // this.items,
//     // this.weight,
//     // this.schedule,
//   });
// }
class RideModel {
  final String type;
  final String price;
  final String pickup;
  final String drop;
  final String distance;
  final String time;
  final double lat;
  final double lng;
  final String phone;
  final int? items;
  final String? weight;
  final String? schedule;

  RideModel({
    required this.type,
    required this.price,
    required this.pickup,
    required this.drop,
    required this.distance,
    required this.time,
    required this.lat,
    required this.lng,
    required this.phone,
    this.items,
    this.weight,
    this.schedule,
  });
}
