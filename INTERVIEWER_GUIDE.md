# Interview Project - Setup Summary

## Project Overview
This Flutter project has been prepared as a live coding interview test. The candidate will implement an airport search and detail app using the FSCompanion API with Riverpod state management.

## What's Already Implemented

### 1. **Dependencies** ([pubspec.yaml](pubspec.yaml))
   - `flutter_riverpod: ^2.6.1` - State management
   - `http: ^1.2.2` - HTTP client for API calls

### 2. **Project Structure**
```
lib/
├── core/network/
│   └── api_service.dart              ✅ Network service with API documentation
├── features/airports/
│   ├── domain/models/                ⏳ Empty - candidate creates Airport model here
│   └── presentation/
│       ├── state/
│       │   └── airports_state.dart   ✅ State class (partial - needs airports list)
│       ├── viewmodel/
│       │   └── airports_viewmodel.dart  ✅ ViewModel skeleton with TODOs
│       └── views/
│           └── airport_list_screen.dart ✅ Basic scaffold with header
└── main.dart                         ✅ App entry with ProviderScope
```

### 3. **API Service** ([lib/core/network/api_service.dart](lib/core/network/api_service.dart))
   - Base URL configured: `https://api.fscompanion.com`
   - Generic `get()` method ready to use
   - Clear documentation about:
     - Required `X-API-Key` header
     - Query parameter `q` for searching
     - Example: `/api/v1/airports/search?q=jfk`

### 4. **State Management** ([lib/features/airports/presentation/state/airports_state.dart](lib/features/airports/presentation/state/airports_state.dart))
   - `AirportsState` class with:
     - `isLoading` flag
     - `error` string
     - Commented out `airports` list (candidate uncomments after creating model)
   - `copyWith` method implemented

### 5. **ViewModel** ([lib/features/airports/presentation/viewmodel/airports_viewmodel.dart](lib/features/airports/presentation/viewmodel/airports_viewmodel.dart))
   - `AirportsViewModel` extends `StateNotifier<AirportsState>`
   - `ApiService` injected
   - `searchAirports()` method skeleton with TODOs
   - Riverpod providers configured:
     - `apiServiceProvider`
     - `airportsViewModelProvider`

### 6. **UI** ([lib/features/airports/presentation/views/airport_list_screen.dart](lib/features/airports/presentation/views/airport_list_screen.dart))
   - Basic `Scaffold` with AppBar
   - Uses `ConsumerWidget` for Riverpod integration
   - Placeholder content with TODO message
   - Ready for candidate to add search field and ListView

## What the Candidate Needs to Implement

### Primary Tasks (Core Requirements)

#### Task 1: Create Airport Model
- **Location:** `lib/features/airports/domain/models/airport.dart`
- **Requirements:**
  - `name` (String)
  - `code` (String - ICAO code)
  - `fromJson` factory constructor
  - Parse API response structure

#### Task 2: Implement API Request
- **Location:** `AirportsViewModel.searchAirports()` method
- **Requirements:**
  - Set API key in `ApiService`
  - Call `/api/v1/airports/search?q={query}`
  - Parse JSON response to Airport models
  - Update state with results
  - Handle errors

#### Task 3: Update State Class
- **Location:** `AirportsState`
- **Requirements:**
  - Uncomment airports list
  - Add to `copyWith` method
  - Import Airport model

#### Task 4: Implement List UI
- **Location:** `AirportListScreen`
- **Requirements:**
  - Add TextField for search input
  - Display ListView of airports
  - Show airport name and code per tile
  - Handle loading state
  - Handle error state
  - Navigate to detail on tap

#### Task 5: Create Detail Screen
- **Location:** `lib/features/airports/presentation/views/airport_detail_screen.dart` (new file)
- **Requirements:**
  - Accept Airport object
  - Display detailed information
  - Implement navigation from list

### Bonus Tasks (If Time Permits)

#### Favorites System
- Add favorite toggle functionality
- Persist favorites (shared_preferences or similar)
- Filter to show only favorites
- Display favorite status in list

## API Information for Candidate

**API Key:** (Provide to candidate during interview)

**Base URL:** `https://api.fscompanion.com`

**Endpoint:** `/api/v1/airports/search`

**Headers:**
```
X-API-Key: <provided-key>
Content-Type: application/json
```

**Query Parameters:**
- `q` - Search term (e.g., "jfk", "los angeles", "heathrow")

**Example Request:**
```
GET https://api.fscompanion.com/api/v1/airports/search?q=jfk
```

## Running the Project

The project is ready to run:
```bash
flutter pub get  # Already done, but candidate may need to run
flutter run
```

## Evaluation Points

### Must-Have (Pass/Fail)
- [ ] Airport model created correctly
- [ ] API integration working
- [ ] List displays airport data
- [ ] Basic error handling
- [ ] Navigation to detail screen works

### Good-to-Have
- [ ] Clean code organization
- [ ] Proper state management usage
- [ ] Loading states handled well
- [ ] Error messages shown to user
- [ ] Good UI/UX practices

### Excellent
- [ ] Favorites system implemented
- [ ] Code is well-commented
- [ ] Edge cases handled
- [ ] Smooth user experience
- [ ] Additional features or polish

## Notes for Interviewer

1. **Before the interview:** 
   - Verify API key is active
   - Test API endpoint is responding
   - Have the key ready to provide

2. **During the interview:**
   - Provide API key when candidate reaches API implementation
   - Observe code organization and problem-solving approach
   - Note how they handle errors and edge cases
   - Check if they read documentation and comments

3. **Time Management:**
   - Allow ~10-15 min for model creation
   - Allow ~15-20 min for API integration
   - Allow ~20-25 min for list UI
   - Allow ~15-20 min for detail screen
   - Allow ~15-20 min for favorites (bonus)

Total: ~60-90 minutes for core tasks

## Troubleshooting

If the candidate encounters issues:
- Check API key is set correctly in ApiService
- Verify internet connection
- Check API response format matches model
- Ensure ProviderScope is at app root (already done)
- Verify imports are correct

Good luck with the interview! 🎯
