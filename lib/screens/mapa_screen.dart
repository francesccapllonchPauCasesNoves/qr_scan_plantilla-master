import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:qr_scan/models/scan_model.dart';

class MapaScreen extends StatefulWidget {
  const MapaScreen({Key? key}) : super(key: key);

  @override
  State<MapaScreen> createState() => _MapaScreenState();
}

class _MapaScreenState extends State<MapaScreen> {
  Completer<GoogleMapController> _controller = Completer();
  MapType _mapType = MapType.normal;
  @override
  Widget build(BuildContext context) {
    
      final ScanModel scan = ModalRoute.of(context)!.settings.arguments as ScanModel;

      final CameraPosition _puntInicial = CameraPosition(
      target: scan.getLatLng(),
      zoom: 17,
      tilt: 50,
      );
    Set<Marker> markers = new Set<Marker>();
    markers.add(new Marker(
      markerId: MarkerId('id1'),
      position: scan.getLatLng(),
      ));
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {Navigator.pop(context);}, 
          icon: Icon(Icons.arrow_back)
        ),
        actions: [
          IconButton(onPressed: () async {
            final GoogleMapController controller = await _controller.future;
            controller.animateCamera(CameraUpdate.newCameraPosition(_puntInicial));
          }, 
          icon: Icon(Icons.my_location)),
          IconButton(onPressed: (){setState(() {
            _mapType = _mapType == MapType.normal
              ? MapType.satellite
              : MapType.normal;
          });}, icon: Icon(Icons.layers))
        ],
      ),
      body: GoogleMap(
        myLocationEnabled: true,
        mapType: _mapType,
        markers: markers,
        initialCameraPosition: _puntInicial,
        onMapCreated: (GoogleMapController controller){
          _controller.complete(controller);
        },
      ),
    );
  }
}
