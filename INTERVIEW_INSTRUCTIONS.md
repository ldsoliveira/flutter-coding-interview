# Flutter Coding Interview - Airport App

Welcome to the coding interview! This project is a Flutter application that displays information about airports using the FSCompanion API.

## Project Structure

The project follows a clean architecture pattern with Riverpod for state management:

```
lib/
├── core/
│   └── network/
│       └── api_service.dart          # Network service for API calls
├── features/
│   └── airports/
│       └── presentation/
│           ├── state/
│           │   └── airports_state.dart       # State class for airports
│           ├── viewmodel/
│           │   └── airports_viewmodel.dart   # ViewModel with business logic
│           └── views/
│               └── airport_list_screen.dart  # Main list screen
└── main.dart                          # App entry point
```

## Getting Started

1. **Install dependencies:**
   ```bash
   flutter pub get
   ```

2. **Set up API Key:**
   The API key will be provided by the interviewer. You'll need to set it in the `ApiService` class.

## API Information

**Base URL:** `https://api.fscompanion.com`

**Endpoint for searching airports:** `/api/v1/airports/search`

**Required Header:** `X-API-Key: <your-api-key-here>`

**Query Parameter:** Use `q` to search for airports
- Example: `/api/v1/airports/search?q=jfk`

## Tasks to Implement

### Task 1: Create the Airport Model
- Create an `Airport` model class in `lib/features/airports/domain/models/airport.dart`
- Include at least the following fields:
  - `name` (String)
  - `code` (String - ICAO code)
  - Any other relevant fields from the API response

### Task 2: Implement the API Request
- Complete the `searchAirports` method in `AirportsViewModel`
- Call the API using the `ApiService`
- Parse the response and convert it to Airport models
- Handle errors appropriately
- Update the state with the airports list

### Task 3: Update the State
- Uncomment and complete the airports list in `AirportsState`
- Ensure the state properly holds the list of airports

### Task 4: Implement the Airport List UI
- In `AirportListScreen`, add a search TextField
- Display the list of airports using ListView
- Each list item should show:
  - Airport name
  - Airport code (ICAO)
- Show loading indicator when fetching data
- Show error message if request fails

### Task 5: Create Airport Detail Screen
- Create a new screen: `lib/features/airports/presentation/views/airport_detail_screen.dart`
- Display detailed information about a selected airport
- Navigate to this screen when a list item is tapped

## Bonus Tasks (If Time Permits)

### Favorites System
- Add ability to mark airports as favorites
- Persist favorites (you can use shared_preferences or any other solution)
- Add a toggle to show only favorites
- Display favorite status in the list

## Tips

- The project already has Riverpod set up
- Use `ConsumerWidget` or `ConsumerStatefulWidget` for screens that need to watch providers
- Use `ref.watch()` to listen to state changes
- Use `ref.read()` to call methods on the ViewModel
- Don't forget to set the API key in the ApiService!

## Running the App

```bash
flutter run
```

Good luck! 🚀
