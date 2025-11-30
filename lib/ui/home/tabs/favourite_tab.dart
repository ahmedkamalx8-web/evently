import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently/data/firebase/events_data_base.dart';
import 'package:evently/data/firebase/firebase_auth.dart';
import 'package:evently/ui/widgets/event_card.dart';
import 'package:flutter/material.dart';

import '../../../data/models/event.dart';

class FavoriteTab extends StatefulWidget {
  const FavoriteTab({super.key});

  @override
  State<FavoriteTab> createState() => _FavoriteTabState();
}

class _FavoriteTabState extends State<FavoriteTab> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = ""; // current search text

  @override
  void initState() {
    super.initState();
    // Listen to every letter the user types
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text.toLowerCase();
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final String userId = FirebaseAuthService.getUserData()?.uid ?? "";

    return SafeArea(
      child: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextFormField(
              controller: _searchController,
              decoration: InputDecoration(
                prefixIcon: Icon(
                  Icons.search,
                  color: Theme.of(context).colorScheme.primary,
                ),
                hintText: "Search in favorites",
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16.0),
                  borderSide: const BorderSide(color: Color(0xff898F9C)),
                ),
                filled: true,
                fillColor: Theme.of(context).colorScheme.surface,
              ),
            ),
          ),

          // Events List with Search
          Expanded(
            child: StreamBuilder<QuerySnapshot<Event>>(
              stream: EventsDatabase.getUserFavoriteList(userId),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Center(child: Text("Error: ${snapshot.error}"));
                }
                if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                  return const Center(child: Text("No favorite events yet"));
                }

                // Get all favorite events
                var allEvents = snapshot.data!.docs
                    .map((doc) => doc.data())
                    .toList();

                // Filter based on search
                final filteredEvents = allEvents.where((event) {
                  final title = (event.title ?? "").toLowerCase();
                  return title.contains(_searchQuery);
                }).toList();

                // Show result
                if (filteredEvents.isEmpty) {
                  return const Center(child: Text("No events match your search"));
                }

                return ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: filteredEvents.length,
                  itemBuilder: (context, index) {
                    return EventCard(event: filteredEvents[index]);
                  },
                  separatorBuilder: (context, index) => const SizedBox(height: 16),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}