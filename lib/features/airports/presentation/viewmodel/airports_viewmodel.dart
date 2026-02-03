import 'package:flutter_coding_interview/features/airports/domain/models/airport.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_coding_interview/core/network/api_service.dart';
import 'package:flutter_coding_interview/features/airports/presentation/state/airports_state.dart';

final apiServiceProvider = Provider<ApiService>((ref) {
  final service = ApiService();
  service.setApiKey('907558d0894c0ae8293c397a6436f8a4f0b58ef200c1bd12a00e79acb1f92d0b');
  return service;
});

class AirportsViewModel extends StateNotifier<AirportsState> {
  final ApiService _apiService;
  
  AirportsViewModel(this._apiService) : super(const AirportsState());
  
  Future<void> searchAirports(String searchTerm) async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      final response = await _apiService.get(
        '/api/v1/airports/search',
        queryParams: {'q': searchTerm},
      );

      final airports = (response as List)
          .map((json) => Airport.fromJson(json))
          .toList();

      state = state.copyWith(
        isLoading: false,
        error: null,
        airports: airports,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to search airports: $e',
      );
    }
  }
}

final airportsViewModelProvider =
    StateNotifierProvider<AirportsViewModel, AirportsState>((ref) {
  final apiService = ref.watch(apiServiceProvider);
  return AirportsViewModel(apiService);
});
