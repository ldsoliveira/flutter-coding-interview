import 'package:flutter_coding_interview/features/airports/domain/models/airport.dart';

class AirportsState {
  final bool isLoading;
  final String? error;
  final List<Airport>? airports;

  
  const AirportsState({
    this.isLoading = false,
    this.error,
    this.airports,
  });
  
  AirportsState copyWith({
    bool? isLoading,
    String? error,
    List<Airport>? airports,
  }) {
    return AirportsState(
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      airports: airports ?? this.airports,
    );
  }
}
