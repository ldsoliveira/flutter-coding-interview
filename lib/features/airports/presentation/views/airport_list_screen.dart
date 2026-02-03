import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_coding_interview/features/airports/presentation/viewmodel/airports_viewmodel.dart';

class AirportListScreen extends ConsumerWidget {
  const AirportListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(airportsViewModelProvider);
    final TextEditingController searchController = TextEditingController();
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Airports'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: searchController,
                decoration: const InputDecoration(
                  labelText: 'Search Airports',
                  border: OutlineInputBorder(),
                ),
                onChanged: (value) {
                  if(value.isNotEmpty && value.length >= 3) {
                    ref.read(airportsViewModelProvider.notifier).searchAirports(value);
                  }
                },
              ),
            ),

            if (state.isLoading)
              const CircularProgressIndicator(),
            if (state.error != null)
              Text(
                state.error ?? 'Please try again',
                style: const TextStyle(color: Colors.red),
              ),
            if (state.airports != null && state.airports!.isNotEmpty)
              Expanded(
                child: ListView.builder(
                  itemCount: state.airports!.length,
                  itemBuilder: (ctx, index) {
                    final airport = state.airports![index];

                    return ListTile(
                      title: Text(airport.name.toString()),
                      subtitle: Text(airport.municipality.toString()),
                    );
                  }
                ),
              ),
          ],
        ),
      ),
    );
  }
}
