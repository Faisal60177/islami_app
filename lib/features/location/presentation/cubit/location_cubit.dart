import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muslim_app/core/constants/default_location.dart';
import 'package:muslim_app/core/services/permission_service.dart';
import 'package:muslim_app/features/location/data/datasources/location_local_data_source.dart';
import 'package:muslim_app/features/location/data/models/location_model.dart';
import 'package:muslim_app/features/location/data/repositories/location_repository.dart';
import 'package:muslim_app/features/location/presentation/cubit/location_state.dart';


class LocationCubit extends Cubit<LocationState> {
  final LocationRepository repository;
  final LocationStorage storage;
  final PermissionService permissionService;

  LocationCubit(this.repository, this.storage, this.permissionService)
      : super(LocationInitial());

  Future<void> loadSavedLocation() async {
    final saved = await storage.getSavedLocation();

    if (saved != null) {
      print("Last Saved Location Loaded:");
      print("Latitude: ${saved.latitude}");
      print("Longitude: ${saved.longitude}");
      print("Time Zone: ${saved.timeZone}");
      print("City: ${saved.city}");
      print("Country: ${saved.country}");

      emit(LocationLoaded(saved));
    } else {
      final defaultLocation = DefaultLocation.location;
      await storage.saveLocation(defaultLocation);

      print("Default Location Saved (first run):");
      print("Latitude: ${defaultLocation.latitude}");
      print("Longitude: ${defaultLocation.longitude}");
      print("Time Zone: ${defaultLocation.timeZone}");
      print("City: ${defaultLocation.city}");
      print("Country: ${defaultLocation.country}");

      emit(LocationLoaded(defaultLocation));
    }
  }

  Future<void> getGPSLocation() async {
    emit(LocationLoading());

    try {
      final access = await permissionService.ensureAccess();
      if (access != LocationAccess.granted) {
        emit(LocationPermissionDenied(access));
        return;
      }

      final location = await repository.getCurrentLocation();
      emit(LocationLoaded(location));
    } catch (e) {
      emit(LocationError(e.toString()));
    }
  }

  Future<void> openSettingsFor(LocationAccess access) async {
    switch (access) {
      case LocationAccess.serviceDisabled:
        await permissionService.openLocationSettings();
      case LocationAccess.deniedForever:
        await permissionService.openAppSettings();
      case LocationAccess.denied:
        await getGPSLocation(); // asks again
      case LocationAccess.granted:
        break;
    }
  }

  Future<void> selectLocation(LocationModel location) async {

    emit(LocationLoaded(location));
  }

  Future<void> searchLocation(String query) async {
    emit(LocationLoading());

    try {
      final results = await repository.searchLocation(query);
      emit(LocationSearchResults(results));
    } catch (e) {
      emit(LocationError(e.toString()));
    }
  }

  Future<void> saveCurrentLocation() async {
    if (state is LocationLoaded) {
      final location = (state as LocationLoaded).location;
      await storage.saveLocation(location);

      print("Location Saved (explicit):");
      print(location.latitude);
      print(location.longitude);
      print(location.timeZone);
      print(location.city);
      print(location.country);
    }
  }

}
