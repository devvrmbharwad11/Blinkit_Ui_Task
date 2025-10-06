import 'package:flutter/material.dart';
import '../data/model/product.dart';
import 'homescreen.dart';

class CategoriesScreen extends StatefulWidget {
  final VoidCallback? onCartUpdated;

  const CategoriesScreen({super.key, this.onCartUpdated});

  @override
  _CategoriesScreenState createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  final TextEditingController _searchController = TextEditingController();
  String? _selectedCategory;
  List<Product> _products = [
    Product(
      name: 'Atta, Dal & Rice',
      imagePath: 'assets/atadal.png',
      price: 100,
      deliveryTime: 16,
      category: 'Grocery & Kitchen',
    ),
    Product(
      name: 'Vegetables & Fruits',
      imagePath: 'assets/vegefru.png',
      price: 50,
      deliveryTime: 16,
      category: 'Grocery & Kitchen',
    ),
    Product(
      name: 'Dairy, Bread & Masala',
      imagePath: 'assets/amulmilk.png',
      price: 30,
      deliveryTime: 16,
      category: 'Grocery & Kitchen',
    ),
    Product(
      name: 'Biscuits & Milk',
      imagePath: 'assets/biscit.png',
      price: 20,
      deliveryTime: 16,
      category: 'Grocery & Kitchen',
    ),
    Product(
      name: 'Dry Fruits & Cereals',
      imagePath: 'assets/dryfruite.png',
      price: 150,
      deliveryTime: 16,
      category: 'Snacks & Drinks',
    ),
    Product(
      name: 'Kitchen & Appliances',
      imagePath: 'assets/kitchen.png',
      price: 200,
      deliveryTime: 16,
      category: 'Snacks & Drinks',
    ),
    Product(
      name: 'Tea & Coffees',
      imagePath: 'assets/goldcoffie.png',
      price: 80,
      deliveryTime: 16,
      category: 'Snacks & Drinks',
    ),
    Product(
      name: 'Ice Creams & More',
      imagePath: 'assets/vanilla.png',
      price: 60,
      deliveryTime: 16,
      category: 'Snacks & Drinks',
    ),
    Product(
      name: 'Atta, Dal & Rice',
      imagePath: 'assets/atadal.png',
      price: 100,
      deliveryTime: 16,
      category: 'Household Essentials',
    ),
    Product(
      name: 'Vegetables & Fruits',
      imagePath: 'assets/vegefru.png',
      price: 50,
      deliveryTime: 16,
      category: 'Household Essentials',
    ),
    Product(
      name: 'Dairy, Bread & Masala',
      imagePath: 'assets/amulmilk.png',
      price: 30,
      deliveryTime: 16,
      category: 'Household Essentials',
    ),
    Product(
      name: 'Biscuits & Milk',
      imagePath: 'assets/biscit.png',
      price: 20,
      deliveryTime: 16,
      category: 'Household Essentials',
    ),
  ];
  List<Product> _filteredProducts = [];

  final List<String> _categories = [
    'Grocery & Kitchen',
    'Snacks & Drinks',
    'Household Essentials',
  ];

  @override
  void initState() {
    super.initState();
    _filteredProducts = _products; // Show all products initially
    _searchController.addListener(() {
      setState(() {
        if (_searchController.text.isEmpty) {
          _filteredProducts = _products;
        } else {
          _filteredProducts = _products
              .where((product) =>
          (_selectedCategory == null || product.category == _selectedCategory) &&
              product.name.toLowerCase().contains(_searchController.text.toLowerCase()))
              .toList();
        }
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _selectCategory(String? category) {
    setState(() {
      _selectedCategory = category;
      _searchController.clear();
      _filteredProducts = _selectedCategory == null
          ? _products
          : _products.where((product) => product.category == _selectedCategory).toList();
    });
  }

  void _addToCart(Product product) {
    setState(() {
      globalCart.add(product);
    });
    widget.onCartUpdated?.call();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${product.name} added to cart')),
    );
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
                        'Hitesh , Vasantnagar, Ahemdabad',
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
                        hintText: _selectedCategory == null
                            ? 'Search all categories'
                            : 'Search in $_selectedCategory',
                        hintStyle: TextStyle(color: Colors.black),
                        suffixIcon: IconButton(
                          icon: Icon(Icons.clear),
                          onPressed: () {
                            _searchController.clear();
                            setState(() {
                              _filteredProducts = _selectedCategory == null
                                  ? _products
                                  : _products
                                  .where((product) => product.category == _selectedCategory)
                                  .toList();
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
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: ChoiceChip(
                      label: Text('All'),
                      selected: _selectedCategory == null,
                      onSelected: (selected) {
                        if (selected) _selectCategory(null);
                      },
                      selectedColor: Colors.amber,
                      backgroundColor: Colors.grey.shade200,
                    ),
                  ),
                  ..._categories
                      .map((category) => Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: ChoiceChip(
                      label: Text(category),
                      selected: _selectedCategory == category,
                      onSelected: (selected) {
                        if (selected) _selectCategory(category);
                      },
                      selectedColor: Colors.amber,
                      backgroundColor: Colors.grey.shade200,
                    ),
                  ))
                      .toList(),
                ],
              ),
            ),
            SizedBox(height: 20),
            // Grocery & Kitchen
            Row(
              children: [
                SizedBox(width: 20),
                Text(
                  'Grocery & Kitchen',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            Row(
              children: _filteredProducts
                  .asMap()
                  .entries
                  .where((entry) => entry.value.category == 'Grocery & Kitchen')
                  .take(4)
                  .map((entry) {
                final product = entry.value;
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 20),
                    child: InkWell(
                      onTap: () => _addToCart(product),
                      child: Card(
                        child: Container(
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              children: [
                                Image.asset(product.imagePath, height: 60, width: 60),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            SizedBox(height: 3),
            Row(
              children: [
                SizedBox(width: 28),
                Text('Atta, Dal &', style: TextStyle(color: Colors.black)),
                SizedBox(width: 30),
                Text('Vegetables &', style: TextStyle(color: Colors.black)),
                SizedBox(width: 20),
                Text('Dairy, Bread &', style: TextStyle(color: Colors.black)),
                SizedBox(width: 20),
                Text('Biscuits &', style: TextStyle(color: Colors.black)),
              ],
            ),
            Row(
              children: [
                SizedBox(width: 28),
                Text(' Rice', style: TextStyle(color: Colors.black)),
                SizedBox(width: 60),
                Text('Fruits', style: TextStyle(color: Colors.black)),
                SizedBox(width: 60),
                Text('Masala', style: TextStyle(color: Colors.black)),
                SizedBox(width: 60),
                Text('Milk', style: TextStyle(color: Colors.black)),
              ],
            ),
            SizedBox(height: 10),
            // Snacks & Drinks
            Row(
              children: [
                SizedBox(width: 20),
                Text(
                  'Snacks & Drinks',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            Row(
              children: _filteredProducts
                  .asMap()
                  .entries
                  .where((entry) => entry.value.category == 'Snacks & Drinks')
                  .take(4)
                  .map((entry) {
                final product = entry.value;
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 20),
                    child: InkWell(
                      onTap: () => _addToCart(product),
                      child: Card(
                        child: Container(
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              children: [
                                Image.asset(product.imagePath, height: 60, width: 60),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            SizedBox(height: 3),
            Row(
              children: [
                SizedBox(width: 28),
                Text('Dry Fruits &', style: TextStyle(color: Colors.black)),
                SizedBox(width: 30),
                Text('Kitchen &', style: TextStyle(color: Colors.black)),
                SizedBox(width: 20),
                Text('Tea &', style: TextStyle(color: Colors.black)),
                SizedBox(width: 60),
                Text('Ice Creams &', style: TextStyle(color: Colors.black)),
              ],
            ),
            Row(
              children: [
                SizedBox(width: 28),
                Text(' Cereals', style: TextStyle(color: Colors.black)),
                SizedBox(width: 40),
                Text('Appliances', style: TextStyle(color: Colors.black)),
                SizedBox(width: 18),
                Text('Coffees', style: TextStyle(color: Colors.black)),
                SizedBox(width: 50),
                Text('much more', style: TextStyle(color: Colors.black)),
              ],
            ),
            SizedBox(height: 10),
            // Household Essentials
            Row(
              children: [
                SizedBox(width: 20),
                Text(
                  'Household Essentials',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            Row(
              children: _filteredProducts
                  .asMap()
                  .entries
                  .where((entry) => entry.value.category == 'Household Essentials')
                  .take(4)
                  .map((entry) {
                final product = entry.value;
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 20),
                    child: InkWell(
                      onTap: () => _addToCart(product),
                      child: Card(
                        child: Container(
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              children: [
                                Image.asset(product.imagePath, height: 60, width: 60),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            SizedBox(height: 3),
            Row(
              children: [
                SizedBox(width: 28),
                Text('Atta, Dal &', style: TextStyle(color: Colors.black)),
                SizedBox(width: 30),
                Text('Vegetables &', style: TextStyle(color: Colors.black)),
                SizedBox(width: 20),
                Text('Dairy, Bread &', style: TextStyle(color: Colors.black)),
                SizedBox(width: 20),
                Text('Biscuits &', style: TextStyle(color: Colors.black)),
              ],
            ),
            Row(
              children: [
                SizedBox(width: 28),
                Text(' Rice', style: TextStyle(color: Colors.black)),
                SizedBox(width: 60),
                Text('Fruits', style: TextStyle(color: Colors.black)),
                SizedBox(width: 60),
                Text('Masala', style: TextStyle(color: Colors.black)),
                SizedBox(width: 60),
                Text('Milk', style: TextStyle(color: Colors.black)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}