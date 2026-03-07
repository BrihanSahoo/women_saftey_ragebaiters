import 'dart:convert';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;

class PlaceService {
  Future<Position> _getLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception("Location services disabled");
    }

    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception("Location permission permanently denied");
    }

    return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
  }

  Future<List<dynamic>> getNearbyPlaces(String type) async {
    Position position = await _getLocation();

    double lat = position.latitude;
    double lon = position.longitude;
    type = type.toLowerCase();

    final url = Uri.parse(
      "http://10.0.2.2:8080/api/places/nearby?lat=$lat&lon=$lon&type=$type",
    );

    final response = await http.get(url);

    print("REQUEST URL: $url");
    print("STATUS CODE: ${response.statusCode}");
    print("BODY: ${response.body}");

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      print("loaded");
      return data["features"];
    } else {
      throw Exception("Failed: ${response.statusCode}");
    }
  }
}
