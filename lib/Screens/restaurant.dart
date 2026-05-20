import 'package:flutter/material.dart';
import 'HomeScreen.dart';

class RestaurantListScreen extends StatelessWidget {
  const RestaurantListScreen({super.key});

  final List<Map<String, dynamic>> restaurants = const [
    {
      "name": "Pizza Hut",
      "category": "pizza",
      "image": "assets/restaurant/pizzaHut.png",
      "rating": 4.5,
      "time": "30-40 min",
    },
    {
      "name": "Burger King",
      "category": "burger",
      "image": "assets/restaurant/burgerKing.png",
      "rating": 4.2,
      "time": "20-30 min",
    },
    {
      "name": "Momo Fiesta",
      "category": "momos",
      "image": "assets/restaurant/momos.png",
      "rating": 4.3,
      "time": "25-35 min",
    },    {
      "name": "Fanta",
      "category": "drinks",
      "image": "assets/restaurant/fanta.png",
      "rating": 4.3,
      "time": "25-35 min",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      appBar: AppBar(
        title: const Text("🍽 Restaurants"),
        backgroundColor: Colors.orange,
        elevation: 0,
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: restaurants.length,
        itemBuilder: (context, index) {
          final res = restaurants[index];

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => HomeScreen(
                    title: res["name"],
                    category: res["category"],
                  ),
                ),
              );
            },

            child: Container(
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                  )
                ],
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // 🔥 IMAGE WITH OVERLAY
                  Stack(
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(20),
                        ),
                        child: Image.asset(
                          res["image"],
                          height: 180,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),

                      // ⭐ RATING BADGE
                      Positioned(
                        top: 10,
                        right: 10,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.star,
                                  color: Colors.orange, size: 14),
                              const SizedBox(width: 3),
                              Text(res["rating"].toString()),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),

                  // 📄 DETAILS
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        Text(
                          res["name"],
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 6),

                        Row(
                          children: [
                            const Icon(Icons.access_time,
                                size: 16, color: Colors.grey),
                            const SizedBox(width: 4),
                            Text(res["time"]),

                            const Spacer(),

                            const Icon(Icons.arrow_forward_ios,
                                size: 14, color: Colors.grey),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}