import 'package:flutter/material.dart';

class DesignSearchDelegate extends SearchDelegate {
  final List<String> searchTerms = [
    "Floral Carpet",
    "Silk Bedspread",
    "Geometric Curtains",
    "Luxury Rug",
    "Hand-crafted Textile",
    "Modern Pattern"
  ];

  @override
  ThemeData appBarTheme(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return theme.copyWith(
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white, // Search bar background
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.black), // Icons color
      ),
      inputDecorationTheme: const InputDecorationTheme(
        hintStyle: TextStyle(color: Colors.grey),
        border: InputBorder.none,
      ),
      scaffoldBackgroundColor: Colors.white, // Results area background
    );
  }

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () {
          query = '';
        },
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () {
        close(context, null);
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    List<String> matchQuery = [];
    for (var item in searchTerms) {
      if (item.toLowerCase().contains(query.toLowerCase())) {
        matchQuery.add(item);
      }
    }

    return Container(
      color: Colors.white,
      child: ListView.builder(
        itemCount: matchQuery.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(matchQuery[index], style: const TextStyle(color: Colors.black)),
            onTap: () {
              // Click logic
            },
          );
        },
      ),
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    List<String> matchQuery = [];
    for (var item in searchTerms) {
      if (item.toLowerCase().contains(query.toLowerCase())) {
        matchQuery.add(item);
      }
    }

    return Container(
      color: Colors.white,
      child: ListView.builder(
        itemCount: matchQuery.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.history, size: 20, color: Colors.grey),
            title: Text(
              matchQuery[index],
              style: const TextStyle(color: Colors.black),
            ),
            onTap: () {
              query = matchQuery[index];
              showResults(context);
            },
          );
        },
      ),
    );
  }
}