import 'package:flutter/material.dart';
import 'screens/HomeScreen.dart';
import 'screens/restaurant.dart';
import 'screens/Cart.dart';

void main() {
  runApp(const MyApp());
}

// GLOBAL CART
List<Map<String, dynamic>> cart = [];

  class MyApp extends StatelessWidget {
    const MyApp({super.key});

    @override
    Widget build(BuildContext context) {
      return MaterialApp(
        debugShowCheckedModeBanner: false,
        title: "Food App",
        theme: ThemeData(
          primarySwatch: Colors.orange,
        ),
        home: const MainScreen(),
      );
    }
  }

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int index = 0;

  final screens = [
    const HomeScreen(
      title: "All Foods",
      category: null, // 👈 SHOW ALL
    ),
    const CartScreen(),
    const RestaurantListScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        selectedItemColor: Colors.orange,
        onTap: (i) => setState(() => index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: "Cart"),
          BottomNavigationBarItem(icon: Icon(Icons.restaurant), label: "Restaurants"),
        ],
      ),
    );
  }
}