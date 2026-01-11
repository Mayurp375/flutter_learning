import 'package:flutter/material.dart';
import 'package:untitled/domain/data_model.dart';
import 'package:untitled/pages/widgets/patient.dart';
import 'package:untitled/util/feed.dart';
import 'package:untitled/util/utils.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _itemController = TextEditingController();
  final List<PatientData> _allItems = Feed().tempPatients;
  List<PatientData> _filteredItems = [];

  @override
  void initState() {
    super.initState();
    _filteredItems = _allItems;
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    setState(() {
      String query = _searchController.text.toLowerCase();
      _filteredItems =
          _allItems.where((item) {
            // Check each field; return true if ANY field contains the query
            return (item.name?.toLowerCase().contains(query) ?? false) ||
                (item.id?.toLowerCase().contains(query) ?? false) ||
                (item.diagnosis?.toLowerCase().contains(query) ?? false) ||
                (item.address?.toLowerCase().contains(query) ?? false) ||
                (item.phone?.toLowerCase().contains(query) ?? false) ||
                (item.gender?.toLowerCase().contains(query) ?? false) ||
                (item.age?.toString().contains(query) ?? false);
          }).toList();
    });
  }

  void _addItem() {
    setState(() {
      if (_itemController.text.isNotEmpty) {
        _allItems.add(
          PatientData(
            id: "P${_allItems.length + 1}",
            name: _itemController.text,
            age: 0,
            gender: "Unknown",
            diagnosis: "Unknown",
            address: "Unknown",
            phone: "Unknown",
            photo: "Unknown",
          ),
        );
        _itemController.clear(); // Clear the input field after adding
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Utils.backgroundCustomColourByHexadecimal(),
      body: Builder(
        builder: (context) {
          return Column(
            children: [
              // --- MODERN SEARCH BAR SECTION ---
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  16.0,
                  16.0,
                  16.0,
                  8.0,
                ), // Top padding for status bar
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30.0),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: TextField(
                    controller: _searchController,
                    onChanged:
                        (value) => setState(
                          () {},
                        ), // Refresh to show/hide the 'X' button
                    decoration: InputDecoration(
                      hintText: 'Search patients...',
                      prefixIcon: const Icon(
                        Icons.search,
                        color: Colors.blueAccent,
                      ),
                      // Only show clear icon if user has typed something
                      suffixIcon:
                          _searchController.text.isNotEmpty
                              ? IconButton(
                                icon: const Icon(Icons.clear),
                                onPressed: () {
                                  _searchController.clear();
                                  _onSearchChanged(); // Ensure list resets
                                },
                              )
                              : null,
                      border: InputBorder.none,
                      // Hide default border
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 15.0,
                        horizontal: 20.0,
                      ),
                    ),
                  ),
                ),
              ),

              // --- PATIENT LIST SECTION ---
              Expanded(
                child:
                    _filteredItems.isEmpty
                        ? const Center(child: Text("No patients found"))
                        : ListView.builder(
                          padding: const EdgeInsets.only(top: 8.0),
                          itemCount: _filteredItems.length,
                          itemBuilder: (context, index) {
                            return PatientCard(patient: _filteredItems[index]);
                          },
                        ),
              ),
            ],
          );
        },
      ),
    );
  }
}
