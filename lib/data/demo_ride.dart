import '../models/ride_model.dart';

List<RideModel> getDemoRides() {
  return List.generate(50, (index) {
    // return RideModel(
    //   type: index % 2 == 0 ? "Logistics" : "Movers & Packers",
    //   price: "₹${400 + index * 20}",
    //   pickup: "Pickup Area ${index + 1}",
    //   drop: "Drop Area ${index + 1}",
    //   distance: "${5 + index} km",
    //   time: "${15 + index} min",
    //   lat: 28.4595 + index * 0.001,
    //   lng: 77.0266 + index * 0.001,
    // );
    return RideModel(
      type: index % 2 == 0 ? "Logistics" : "Movers & Packers",
      price: "₹${400 + index * 20}",
      pickup: "Pickup Area ${index + 1}",
      drop: "Drop Area ${index + 1}",
      distance: "${5 + index} km",
      time: "${15 + index} min",
      lat: 28.4595 + index * 0.001,
      lng: 77.0266 + index * 0.001,

      // 🔥 ADD THIS
      phone: "8889129529",
    );
  });
}
