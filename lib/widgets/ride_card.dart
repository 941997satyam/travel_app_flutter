import 'package:flutter/material.dart';

import '../models/ride_model.dart';
import '../ride_details.dart';

class RideCard extends StatelessWidget {
  final RideModel ride;

  const RideCard({super.key, required this.ride});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => RideDetailsScreen(ride: ride)),
        );
      },
      child: Card(
        margin: const EdgeInsets.only(bottom: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// TOP ROW
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Chip(
                    backgroundColor: Colors.green.shade100,
                    label: Text(
                      ride.type,
                      style: TextStyle(
                        color: Colors.green.shade800,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Text(
                    ride.price,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 8),
              Text("Pickup: ${ride.pickup}"),
              Text("Drop: ${ride.drop}"),
              const SizedBox(height: 6),

              /// ICON ROW
              Row(
                children: [
                  const Icon(Icons.location_on, size: 18, color: Colors.green),
                  const SizedBox(width: 4),
                  Text(ride.distance),
                  const SizedBox(width: 16),
                  const Icon(Icons.watch_later, size: 18, color: Colors.grey),
                  const SizedBox(width: 4),
                  Text(ride.time),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
