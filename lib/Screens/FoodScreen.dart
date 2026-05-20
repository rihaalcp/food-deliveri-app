import 'package:flutter/material.dart';
import '../models/food_model.dart';
import '../main.dart';

class DetailScreen extends StatefulWidget {
  final Food food;

  const DetailScreen({super.key, required this.food});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {

  // 🔹 GET QTY
  int getQty() {
    int index = cart.indexWhere((item) => item['food'] == widget.food);
    return index != -1 ? cart[index]['qty'] : 0;
  }

  // 🔹 ADD ITEM
  void addItem() {
    int index = cart.indexWhere((item) => item['food'] == widget.food);

    setState(() {
      if (index != -1) {
        cart[index]['qty']++;
      } else {
        cart.add({
          "food": widget.food,
          "qty": 1,
        });
      }
    });
  }

  // 🔹 REMOVE ITEM
  void removeItem() {
    int index = cart.indexWhere((item) => item['food'] == widget.food);

    if (index != -1) {
      setState(() {
        if (cart[index]['qty'] > 1) {
          cart[index]['qty']--;
        } else {
          cart.removeAt(index);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    int qty = getQty();

    return Scaffold(
      body: Column(
        children: [

          // 🔥 IMAGE SLIDER
          Stack(
            children: [
              SizedBox(
                height: 300,
                child: PageView.builder(
                  itemCount: widget.food.images.length,
                  itemBuilder: (context, index) {
                    return Image.asset(
                      widget.food.images[index],
                      width: double.infinity,
                      fit: BoxFit.cover,
                    );
                  },
                ),
              ),

              // 🔙 BACK BUTTON
              Positioned(
                top: 40,
                left: 10,
                child: CircleAvatar(
                  backgroundColor: Colors.black54,
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
              ),
            ],
          ),

          // 🔽 DETAILS
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    widget.food.name,
                    style: const TextStyle(
                        fontSize: 26, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    "₹${widget.food.price}",
                    style: const TextStyle(
                        fontSize: 22,
                        color: Colors.orange,
                        fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 15),

                  const Text(
                    "Delicious food made with fresh ingredients. Perfect taste and quality guaranteed!",
                    style: TextStyle(color: Colors.grey),
                  ),

                  const Spacer(),

                  // 🔥 BUTTON SECTION
                  qty == 0
                      ? SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      onPressed: addItem,
                      child: const Text(
                        "Add to Cart",
                        style: TextStyle(fontSize: 18),
                      ),
                    ),
                  )
                      : Column(
                    children: [

                      // ➖➕ QUANTITY
                      Container(
                        padding:
                        const EdgeInsets.symmetric(horizontal: 10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Colors.orange.withOpacity(0.1),
                        ),
                        child: Row(
                          mainAxisAlignment:
                          MainAxisAlignment.center,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.remove),
                              onPressed: removeItem,
                            ),
                            Text(
                              qty.toString(),
                              style:
                              const TextStyle(fontSize: 18),
                            ),
                            IconButton(
                              icon: const Icon(Icons.add),
                              onPressed: addItem,
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 10),

                      // 🛒 ADD TO CART WITH TOTAL
                      SizedBox(
                        width: double.infinity,
                        height: 55,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                            shape: RoundedRectangleBorder(
                              borderRadius:
                              BorderRadius.circular(15),
                            ),
                          ),
                          onPressed: () {
                            ScaffoldMessenger.of(context)
                                .showSnackBar(
                              SnackBar(
                                content: Text(
                                  "${widget.food.name} ($qty items) added",
                                ),
                              ),
                            );
                          },
                          child: Text(
                            "Add to Cart ₹${widget.food.price * qty}",
                            style:
                            const TextStyle(fontSize: 18),
                          ),
                        ),
                      )
                    ],
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}