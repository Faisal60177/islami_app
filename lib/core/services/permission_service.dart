import 'package:geolocator/geolocator.dart';

enum LocationAccess { granted, serviceDisabled, denied, deniedForever }

class PermissionService {

  Future<LocationAccess> ensureAccess() async {
    if(!await Geolocator.isLocationServiceEnabled()) {
      return LocationAccess.serviceDisabled;
    }

    var permission = await Geolocator.checkPermission();
    if(permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    return switch (permission) {
      LocationPermission.denied ||
    LocationPermission.unableToDetermine => LocationAccess.denied,
    LocationPermission.deniedForever => LocationAccess.deniedForever,
    _ => LocationAccess.granted,
    };
  }

  Future<bool> openAppSettings() => Geolocator.openAppSettings();
  Future<bool> openLocationSettings() => Geolocator.openLocationSettings();
}