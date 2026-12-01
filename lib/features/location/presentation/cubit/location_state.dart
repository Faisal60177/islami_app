import 'package:muslim_app/features/location/data/models/location_model.dart';
import 'package:muslim_app/core/services/permission_service.dart';


abstract class LocationState {}

class LocationInitial extends LocationState {}

class LocationLoading extends LocationState {}

class LocationLoaded extends LocationState {
  final LocationModel location;
  LocationLoaded(this.location);
}

class LocationSearchResults extends LocationState {
  final List<LocationModel> results;
  LocationSearchResults(this.results);
}


class LocationPermissionDenied extends LocationState {
  final LocationAccess access;
  LocationPermissionDenied(this.access);
}

class LocationError extends LocationState {
  final String message;
  LocationError(this.message);
}