import 'package:flutter/material.dart';
import 'package:blinkit_ui_task/screens/home_page_content.dart';

class OnboadingScreen extends StatefulWidget {
  const OnboadingScreen({super.key});

  @override
  _OnboadingScreenState createState() => _OnboadingScreenState();
}

class _OnboadingScreenState extends State<OnboadingScreen> {
  final TextEditingController _phoneController = TextEditingController();
  String _userName = 'Hitesh';
  String? _phoneNumber;
  bool _isValidPhone = true;

  void _loginWithZomato() {
     setState(() {
       Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => home_page_content(),));
     });
  }

  void _loginWithPhone() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Login with Phone Number'),
        content: TextField(
          controller: _phoneController,
          keyboardType: TextInputType.phone,
          decoration: InputDecoration(
            labelText: 'Phone Number',
            errorText: _isValidPhone ? null : 'Enter a valid phone number',
          ),
          onChanged: (value) {
            setState(() {
              _phoneNumber = value;
              _isValidPhone = value.length >= 10;
            });
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              if (_phoneNumber != null && _phoneNumber!.length >= 10) {
                Navigator.pop(context);
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const home_page_content()),
                );
              } else {
                setState(() {
                  _isValidPhone = false;
                });
              }
            },
            child: const Text('Login'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('')),
      body: Column(
        children: [
          Expanded(
            child: Column(
              children: [
                Row(
                  children: [
                    Image.asset('assets/banana.png', width: 85, height: 85),
                    const SizedBox(width: 20),
                    Image.asset('assets/pampers.png', width: 85, height: 85),
                    const SizedBox(width: 20),
                    Image.asset('assets/dairymilk.png', width: 85, height: 85),
                    const SizedBox(width: 20),
                    Image.asset('assets/perfurm.png', width: 85, height: 85),
                  ],
                ),
                const SizedBox(height: 30),
                Row(
                  children: [
                    Image.asset('assets/nescafe.png', width: 85, height: 85),
                    const SizedBox(width: 20),
                    Image.asset('assets/chamchi.png', width: 85, height: 85),
                    const SizedBox(width: 20),
                    Image.asset('assets/vanilla.png', width: 85, height: 85),
                    const SizedBox(width: 20),
                    Image.asset('assets/divy.png', width: 90, height: 75),
                  ],
                ),
                const SizedBox(height: 30),
                Row(
                  children: [
                    const SizedBox(width: 30),
                    Image.asset('assets/fruit.png', width: 85, height: 85),
                    const SizedBox(width: 20),
                    Image.asset('assets/brocli.png', width: 85, height: 85),
                    const SizedBox(width: 20),
                    Image.asset('assets/keshking.png', width: 85, height: 85),
                    const SizedBox(width: 20),
                  ],
                ),
                const SizedBox(height: 30),
                Row(
                  children: [
                    const SizedBox(width: 80),
                    Image.asset('assets/blinkitbg.png', width: 230, height: 100),
                    const SizedBox(width: 80),
                  ],
                ),
                Row(
                  children: [
                    const SizedBox(width: 100),
                    const Text(
                      'India’s last minute app',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 80),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    const SizedBox(width: 150),
                    Text(
                      _userName,
                      style: const TextStyle(fontSize: 20),
                    ),
                    const SizedBox(width: 80),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    const SizedBox(width: 130),
                    Text(
                      _phoneNumber ?? 'Enter phone number',
                      style: TextStyle(
                        fontSize: 18,
                        color: _isValidPhone ? Colors.grey : Colors.red,
                      ),
                    ),
                    const SizedBox(width: 80),
                  ],
                ),
                const SizedBox(height: 10),
                Container(
                  height: 70,
                  width: 250,
                  decoration: BoxDecoration(
                    shape: BoxShape.rectangle,
                    color: Colors.pinkAccent.shade200,
                    border: Border.all(),
                    borderRadius: const BorderRadius.all(Radius.circular(18.0)),
                  ),
                  child: InkWell(
                    onTap: _loginWithZomato,
                    child: Row(
                      children: [
                        const SizedBox(width: 15),
                        const Text(
                          'Login  with',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Image.asset(
                          'assets/zomato.png',
                          height: 80,
                          width: 110,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    const SizedBox(width: 10),
                    const Text(
                      'Access your saved addresses from Zomato automatically!',
                      style: TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                TextButton(
                  onPressed: _loginWithPhone,
                  child: const Text(
                    'or login with phone number',
                    style: TextStyle(fontSize: 18, color: Colors.lightGreen),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}