import 'package:flutter/material.dart';
import '../data/model/product.dart';


List<Product> globalCart = [];

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  _HomescreenState createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Product> _products = [
    Product(name: 'Golden Glass', imagePath: 'assets/glass.png', price: 99, deliveryTime: 16),
    Product(name: 'Gulab Jamun', imagePath: 'assets/jamun.png', price: 80, deliveryTime: 16),
    Product(name: 'Bikaji Bhujiya', imagePath: 'assets/bhujiya.png', price: 75, deliveryTime: 16),
    Product(name: 'Amul Taaza', imagePath: 'assets/amultaza.png', price: 27, deliveryTime: 16),
    Product(name: 'Potato (Aloo)', imagePath: 'assets/aloo.png', price: 37, deliveryTime: 16),
    Product(name: 'Hybrid Tomato', imagePath: 'assets/tamato.png', price: 37, deliveryTime: 16),
  ];
  List<Product> _filteredProducts = [];

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() {
        _filteredProducts = _searchController.text.isEmpty
            ? []
            : _products
            .where((product) =>
            product.name.toLowerCase().contains(_searchController.text.toLowerCase()))
            .toList();
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void addToCart(Product product) {
    setState(() {
      globalCart.add(product);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${product.name} added to cart')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final displayProducts = _filteredProducts.isNotEmpty ? _filteredProducts : _products;
    return Scaffold(
      body: SingleChildScrollView(
        physics: AlwaysScrollableScrollPhysics(),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(color: Colors.redAccent.shade200),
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
                        backgroundColor: Colors.black,
                        child: Icon(Icons.person, color: Colors.white),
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
                      controller: _searchController,
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.search_sharp),
                        fillColor: Colors.white,
                        filled: true,
                        hintText: 'Search "ice cream"',
                        hintStyle: TextStyle(color: Colors.black),
                        suffixIcon: IconButton(
                          icon: Icon(Icons.clear),
                          onPressed: () {
                            _searchController.clear();
                            setState(() {
                              _filteredProducts = [];
                            });
                          },
                        ),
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
              children: [
                SizedBox(width: 20),
                Text(
                  'Products',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.7,
              ),
              padding: EdgeInsets.all(20),
              itemCount: displayProducts.length,
              itemBuilder: (context, index) {
                final product = displayProducts[index];
                return InkWell(
                  onTap: (){
                    addToCart(product);
                  },
                  child: Card(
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
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}