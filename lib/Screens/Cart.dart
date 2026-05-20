import 'package:flutter/material.dart';
import '../main.dart';
import '../models/food_model.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {

  // 🔹 TOTAL PRICE
  int getTotal() {
    int total = 0;
    for (var item in cart) {
      final Food food = item['food'];
      int qty = item['qty'];
      total += food.price * qty;
    }
    return total;
  }

  // 🔹 TOTAL ITEMS
  int getTotalItems() {
    int count = 0;
    for (var item in cart) {
      count += item['qty'] as int;
    }
    return count;
  }

  // 🔹 REMOVE ITEM
  void removeItem(int index) {
    setState(() {
      cart.removeAt(index);
    });
  }

  // 🔹 INCREASE
  void increaseQty(int index) {
    setState(() {
      cart[index]['qty']++;
    });
  }

  // 🔹 DECREASE
  void decreaseQty(int index) {
    setState(() {
      if (cart[index]['qty'] > 1) {
        cart[index]['qty']--;
      } else {
        cart.removeAt(index);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),

      appBar: AppBar(
        title: const Text("🛒 Cart"),
        backgroundColor: Colors.orange,
        elevation: 0,
      ),

      body: cart.isEmpty
          ? const Center(
        child: Text(
          "Cart is empty 😔",
          style: TextStyle(fontSize: 18),
        ),
      )
          : Column(
        children: [

          // 🔥 CART LIST
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: cart.length,
              itemBuilder: (context, index) {

                final Food food = cart[index]['food'];
                int qty = cart[index]['qty'];

                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: const [
                      BoxShadow(color: Colors.black12, blurRadius: 6)
                    ],
                  ),
                  child: Row(
                    children: [

                      // 🍔 IMAGE
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          food.image,
                          height: 70,
                          width: 70,
                          fit: BoxFit.cover,
                        ),
                      ),

                      const SizedBox(width: 12),

                      // 📄 DETAILS
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              food.name,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 5),

                            // 🔹 UNIT PRICE
                            Text(
                              "₹${food.price} x $qty",
                              style: const TextStyle(color: Colors.grey),
                            ),

                            // 🔥 ITEM TOTAL
                            Text(
                              "₹${food.price * qty}",
                              style: const TextStyle(
                                color: Colors.orange,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // ➖➕ BUTTONS
                      // Row(
                      //   children: [
                      //     IconButton(
                      //       icon: const Icon(Icons.remove),
                      //       onPressed: () => decreaseQty(index),
                      //     ),
                      //
                      //     Text(
                      //       qty.toString(),
                      //       style: const TextStyle(fontSize: 16),
                      //     ),
                      //
                      //     IconButton(
                      //       icon: const Icon(Icons.add),
                      //       onPressed: () => increaseQty(index),
                      //     ),
                      //   ],
                      // ),

                      // ❌ DELETE
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => removeItem(index),
                      )
                    ],
                  ),
                );
              },
            ),
          ),

          // 💰 BOTTOM TOTAL BAR
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(color: Colors.black12, blurRadius: 10)
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Items: ${getTotalItems()}",
                      style: const TextStyle(fontSize: 14),
                    ),
                    Text(
                      "Total: ₹${getTotal()}",
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 25, vertical: 12),
                  ),
                  onPressed: () {},
                  child: const Text("Checkout",style: TextStyle(color: Colors.white),),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}