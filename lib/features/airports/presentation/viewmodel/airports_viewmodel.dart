import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_coding_interview/core/network/api_service.dart';
import 'package:flutter_coding_interview/features/airports/presentation/state/airports_state.dart';

final apiServiceProvider = Provider<ApiService>((ref) {
  return ApiService();
});

class AirportsViewModel extends StateNotifier<AirportsState> {
  final ApiService _apiService;
  
  AirportsViewModel(this._apiService) : super(const AirportsState());
  
  Future<void> searchAirports(String searchTerm) async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      // TODO: Make the API call here
      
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
