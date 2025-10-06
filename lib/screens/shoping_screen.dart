import 'package:flutter/material.dart';

import 'homescreen.dart';

class ShopingScreen extends StatefulWidget {
  const ShopingScreen({super.key});

  @override
  _ShopingScreenState createState() => _ShopingScreenState();
}

class _ShopingScreenState extends State<ShopingScreen> {
  void _clearCart() {
    setState(() {
      globalCart.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        physics: AlwaysScrollableScrollPhysics(),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(color: Colors.orange.shade300),
              child: Column(
                children: [
                  SizedBox(height: 30),
                  Row(
                    children: [
                      SizedBox(width: 20),
                      Text(
                        'Blinkit in',
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                    ],
                  ),
                  SizedBox(height: 2),
                  Row(
                    children: [
                      SizedBox(width: 20),
                      Text(
                        '16 minutes',
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                      SizedBox(width: 250),
                      CircleAvatar(
                        backgroundColor: Colors.white,
                        child: Icon(Icons.person, color: Colors.black),
                        radius: 13,
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      SizedBox(width: 20),
                      Text(
                        'Home - ',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        'Hitesh, Vasantnagar, Ahmedabad',
                        style: TextStyle(fontSize: 16, color: Colors.white),
                      ),
                      Icon(Icons.arrow_drop_down),
                    ],
                  ),
                  SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: TextField(
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.search_sharp),
                        fillColor: Colors.white,
                        filled: true,
                        hintText: 'Search "ice cream"',
                        hintStyle: TextStyle(color: Colors.black),
                        suffixIcon: Icon(Icons.mic),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(15)),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset('assets/shoppingcart.png', height: 140, width: 140),
              ],
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Your Cart',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                ),
              ],
            ),
            SizedBox(height: 10),
            globalCart.isEmpty
                ? Column(
              children: [
                Text('Your cart is empty.'),
                Text('Items you order will show up here.'),
              ],
            )
                : GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.7,
              ),
              padding: EdgeInsets.all(20),
              itemCount: globalCart.length,
              itemBuilder: (context, index) {
                final product = globalCart[index];
                return Card(
                  child: Column(
                    children: [
                      Image.asset(
                        product.imagePath,
                        height: 80,
                        width: 80,
                        fit: BoxFit.cover,
                      ),
                      Text(product.name),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset('assets/timer.png', height: 15, width: 15),
                          Text('${product.deliveryTime} MINS', style: TextStyle(color: Colors.grey)),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.currency_rupee, color: Colors.black),
                          Text('${product.price}', style: TextStyle(color: Colors.black, fontSize: 20)),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
            if (globalCart.isNotEmpty)
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: ElevatedButton(
                  onPressed: _clearCart,
                  child: Text('Clear Cart'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red.shade400,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}