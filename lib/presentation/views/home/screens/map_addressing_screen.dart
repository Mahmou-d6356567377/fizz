import 'package:fizz/core/routers/go_router.dart';
import 'package:fizz/presentation/views/home/widgets/address_card.dart';
import 'package:fizz/presentation/views/home/widgets/custom_app_bar.dart';
import 'package:fizz/presentation/views/home/widgets/map_widget.dart';
import 'package:fizz/presentation/views/user_info/widgets/vector_background.dart';
import 'package:fizz/presentation/views/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geocoding/geocoding.dart'; // <-- add this in pubspec.yaml

class MapAddressingScreen extends StatefulWidget {
  const MapAddressingScreen({super.key, required this.isadmin});
  final bool isadmin;

  @override
  State<MapAddressingScreen> createState() => _MapAddressingScreenState();
}

class _MapAddressingScreenState extends State<MapAddressingScreen> {
  LatLng? selectedLocation;
  String? selectedAddress;

  Future<void> _getAddressFromLatLng(LatLng pos) async {
    try {
      List<Placemark> placemarks =
          await placemarkFromCoordinates(pos.latitude, pos.longitude);
      if (placemarks.isNotEmpty) {
        final place = placemarks.first;
        setState(() {
          selectedAddress =
              "${place.street}, ${place.locality}, ${place.country}";
        });
      }
    } catch (e) {
      setState(() {
        selectedAddress = "تعذر الحصول على العنوان";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          VectorBackGround(),
          Column(
            children: [
              const SizedBox(height: 60),
              CustomAppBar(
                title: widget.isadmin
                    ? 'توجه الى العميل'
                    : 'اذهب الى عنوان الطلب',
              ),
              Expanded(
                child: MapWidget(
                  onLocationSelected: (LatLng pos) {
                    setState(() {
                      selectedLocation = pos;
                      selectedAddress = null; // reset while fetching
                    });
                    _getAddressFromLatLng(pos);
                  },
                ),
              ),
              AddressCard(
                location: selectedLocation,
                address: selectedAddress,
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12.0, vertical: 20),
                child: CustomButton(
                  onPressed: () {
                    if (selectedLocation != null) {
                      GoRouter.of(context)
                          .push(Routers.orderrecievingscreen);
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("اختر موقعًا أولاً")),
                      );
                    }
                  },
                  title: widget.isadmin
                      ? 'الوصول الى العميل'
                      : 'الوصول الى عنوان الطلب',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
