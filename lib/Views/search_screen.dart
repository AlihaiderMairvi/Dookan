import 'package:dokanapp/Services/search.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:dokanapp/Models/SearchModelListing.dart';

class SearchScreenView extends StatefulWidget {
  const SearchScreenView({super.key});

  @override
  State<SearchScreenView> createState() => _SearchScreenViewState();
}

class _SearchScreenViewState extends State<SearchScreenView> {
  final TextEditingController _searchController = TextEditingController();
  final SearchServices _searchServices = SearchServices();

  bool _isLoading = false;
  List<Product> _results = []; // assuming your model has a "Product" list

  // Example: Replace with your actual token
  String token = 'https://karyana-apis-backend.vercel.app';

  void _searchProducts() async {
    if (_searchController.text.isEmpty) return;

    setState(() {
      _isLoading = true;
      _results.clear();
    });

    try {
      final response = await _searchServices.searchProduct(
        token,
        _searchController.text.trim(),
      );

      setState(() {
        _results = response.products ?? []; // depends on your model
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Search Product"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(100.0),
                ),
                hintText: "Search your products....",
                hintStyle: GoogleFonts.urbanist(
                  fontWeight: FontWeight.w400,
                  fontSize: 13,
                ),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: _searchProducts,
                ),
              ),
              onSubmitted: (_) => _searchProducts(),
            ),
          ),

          // Loader
          if (_isLoading) const CircularProgressIndicator(),

          // Results
          Expanded(
            child: _results.isEmpty && !_isLoading
                ? const Center(child: Text("No products found"))
                : ListView.builder(
              itemCount: _results.length,
              itemBuilder: (context, index) {
                final product = _results[index];
                return ListTile(
                  title: Text(product.name ?? "No name"),
                  // subtitle: Text("Price: ${product.price ?? ''}"),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
