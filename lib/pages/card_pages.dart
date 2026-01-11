import 'package:flutter/material.dart';
import 'package:untitled/domain/data_model.dart';
import 'package:untitled/util/feed.dart';
import 'package:untitled/util/utils.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});
  
  // Design Tip: Avoid logic in the build method. Use final for lists.
  final List<MyDataItem> list = Feed.mydataList;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Using your custom background color
      backgroundColor: Utils.backgroundCustomColourByHexadecimal(),
      body: ListView.builder(
        // Use a slight top padding so the first card isn't touching the AppBar
        padding: const EdgeInsets.symmetric(vertical: 12),
        itemCount: list.length,
        itemBuilder: (context, index) {
          return MyCustomCard(
            cardTitle: list[index].title,
            description: list[index].description,
          );
        },
      ),
    );
  }
}

class MyCustomCard extends StatelessWidget {
  final String cardTitle;
  final String description;

  const MyCustomCard({
    super.key,
    required this.cardTitle,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      // We use ClipRRect to ensure the accent bar doesn't overflow the rounded corners
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: IntrinsicHeight( // Ensures the vertical bar matches the height of the text
          child: Row(
            children: [
              // 1. Vertical Accent Bar (Branding)
              Container(
                width: 5,
                color: Colors.blueAccent, // Change this color based on category
              ),
              
              // 2. Text Content
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        cardTitle,
                        style: const TextStyle(
                          fontSize: 18, 
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.2,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        description,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.black.withOpacity(0.6),
                          height: 1.4, // Adds line-height for better readability
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              
              // 3. Optional: Small "Read More" Arrow
              const Padding(
                padding: EdgeInsets.only(right: 12.0),
                child: Icon(Icons.chevron_right, color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
