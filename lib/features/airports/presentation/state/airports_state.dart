class AirportsState {
  final bool isLoading;
  final String? error;

  
  const AirportsState({
    this.isLoading = false,
    this.error,

  });
  
  AirportsState copyWith({
    bool? isLoading,
    String? error,

  }) {
    return AirportsState(
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}
