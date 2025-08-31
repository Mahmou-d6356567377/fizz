import 'dart:convert';

import 'package:fizz/core/consts/const_colors.dart';
import 'package:fizz/core/consts/const_fonts.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class AddressCard extends StatelessWidget {
  const AddressCard({super.key, this.location, this.address});

  final LatLng? location;
  final String? address;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2)),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          IconButton(
            icon: const Icon(Icons.phone, color: Colors.red),
            onPressed: () {
              // Add phone action here
            },
          ),
         Spacer(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
               Text(
                address ?? 'something wrong',
                style: ConstFonts.sstnormalblack16,
                textDirection: TextDirection.rtl,
              ),
              const SizedBox(height: 4),
               Text(
                latin1.name,
                style:ConstFonts.sstnormalblack16,
                textDirection: TextDirection.rtl,
              ),
            ],
          ),
          IconButton(
            icon:  Icon(Icons.location_pin, color: ConstColors.darkteal),
            onPressed: () {
              // Add location action here
            },
          ),
        ],
      ),
    );
  }
}
