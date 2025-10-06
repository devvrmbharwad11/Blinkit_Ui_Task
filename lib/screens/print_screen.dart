import 'package:flutter/material.dart';

class PrintScreen extends StatelessWidget {
  const PrintScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SingleChildScrollView(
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
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.search_sharp),
                          fillColor: Colors.white,
                          filled: true,
                          hintText: 'search "ice cream"',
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
              Container(
                height: 600,
                width: double.infinity,
                decoration: BoxDecoration(color: Colors.pink.shade100),
                child: Column(
                  children: [
                    SizedBox(height: 30),

                    Row(
                      children: [
                        SizedBox(width: 120),
                        Text(
                          'Print Store',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        SizedBox(width: 70),
                        Text(
                          'Blinkit ensures secure prints at every stage',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: Container(
                        decoration: BoxDecoration(color: Colors.white),
                        child: Column(
                          children: [
                            SizedBox(height: 30),
                            Row(
                              children: [
                                SizedBox(width: 20),
                                Text(
                                  'Documents',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 5),
                            Row(
                              children: [
                                SizedBox(width: 20),
                                Text('✦'),
                                SizedBox(width: 10),
                                Text('Price starting at rs 3/page'),
                              ],
                            ),

                            Row(
                              children: [
                                SizedBox(width: 20),
                                Text('✦'),
                                SizedBox(width: 10),
                                Text('Paper quality: 70 GSM'),
                              ],
                            ),
                            Row(
                              children: [
                                SizedBox(width: 20),
                                Text('✦'),
                                SizedBox(width: 10),
                                Text('Single side prints'),
                              ],
                            ),

                            SizedBox(height: 10),
                            Row(
                              children: [
                                SizedBox(height: 20, width: 20),
                                ElevatedButton(
                                  onPressed: () {},
                                  child: Text(
                                    'Upload Files',
                                    style: TextStyle(color: Colors.white),
                                  ),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.green.shade400,
                                  ),
                                ),
                                SizedBox(width: 100),
                                Image.asset(
                                  'assets/print.png',
                                  height: 100,
                                  width: 100,
                                ),
                              ],
                            ),
                            SizedBox(height: 20),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}