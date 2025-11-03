import 'package:flutter/material.dart';
import 'theater_screen.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: const DecorationImage(
            image: AssetImage('assets/bg.jpg'),
            fit: BoxFit.cover,
            alignment: Alignment(0, 0.8),
          ),
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xB3B3B3B3), // abu-abu transparan di atas
              Color(0xFF0B0B0E), // hitam pekat di bawah
            ],
            stops: [0.25, 1.0],
          ),
          backgroundBlendMode: BlendMode.darken,
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 36),
            child: Column(
              children: [
                const Text(
                  'Sign-up',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  "Let's get started",
                  style: TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 28),

                // Input Fields
                _buildTextField(Icons.person_outline, 'Your Full Name'),
                const SizedBox(height: 12),
                _buildTextField(Icons.email_outlined, 'Email'),
                const SizedBox(height: 12),
                _buildTextField(Icons.lock_outline, 'Password', obscure: true),
                const SizedBox(height: 12),
                _buildTextField(Icons.lock_outline, 'Confirm Password', obscure: true),
                const SizedBox(height: 18),

                // Register Button
                ElevatedButton(
                  onPressed: () {
                    // Setelah register, masuk ke halaman theater
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const TheaterScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF3B3A5B),
                    minimumSize: const Size(double.infinity, 52),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text('Register', style: TextStyle(fontSize: 18)),
                ),

                const SizedBox(height: 18),
                const Text(
                  "Already have an account? Go back to login",
                  style: TextStyle(color: Colors.white70),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(IconData icon, String hint, {bool obscure = false}) {
    return TextField(
      obscureText: obscure,
      decoration: InputDecoration(
        prefixIcon: Icon(icon),
        hintText: hint,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 18),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
