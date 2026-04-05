import 'package:flutter/material.dart';
import 'login.dart';
import 'home_page.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _passController = TextEditingController();
  final TextEditingController _confirmPassController = TextEditingController();

  // Colors constant for consistency
  static const Color solidSage = Color(0xFFABC270);
  static const Color sunsetOrange = Color(0xFFFDA769);
  static const Color darkMocha = Color(0xFF473C33);
  static const Color softCream = Color(0xFFF9F7F2);

  bool _obscurePassword = true;
  bool _isAgreed = false;

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      if (!_isAgreed) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Please agree to the Terms & Conditions"),
            backgroundColor: darkMocha,
          ),
        );
        return;
      }
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const KarigariHomeScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: softCream, // Updated Background
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        toolbarHeight: 45,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: darkMocha, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: const Text(
          'Karigari',
          style: TextStyle(
              color: darkMocha,
              fontWeight: FontWeight.w800,
              fontSize: 20,
              letterSpacing: 2
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                const SizedBox(height: 30),
                const Text(
                  "Create Account",
                  style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w900,
                      color: darkMocha,
                      letterSpacing: -0.5
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  "Join our community of handcrafted AI designs.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14, color: solidSage, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 35),

                // Input Card
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(25),
                    boxShadow: [
                      BoxShadow(
                        color: darkMocha.withOpacity(0.05),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      )
                    ],
                  ),
                  child: Column(
                    children: [
                      _buildInputField(
                        label: "Full Name",
                        hint: "Enter your name",
                        icon: Icons.person_outline,
                        validator: (val) => val!.isEmpty ? "Enter your name" : null,
                      ),
                      const SizedBox(height: 15),
                      _buildInputField(
                        label: "Email Address",
                        hint: "email@example.com",
                        icon: Icons.email_outlined,
                        validator: (val) {
                          if (val!.isEmpty) return "Enter email";
                          if (!val.contains('@')) return "Enter a valid email";
                          return null;
                        },
                      ),
                      const SizedBox(height: 15),
                      _buildInputField(
                        label: "Password",
                        hint: "••••••••",
                        isPassword: true,
                        icon: Icons.lock_outline,
                        controller: _passController,
                        obscureText: _obscurePassword,
                        onToggle: () => setState(() => _obscurePassword = !_obscurePassword),
                        validator: (val) => val!.length < 6 ? "Minimum 6 characters" : null,
                      ),
                      const SizedBox(height: 15),
                      _buildInputField(
                        label: "Confirm Password",
                        hint: "••••••••",
                        isPassword: true,
                        icon: Icons.lock_reset_outlined,
                        controller: _confirmPassController,
                        obscureText: true,
                        validator: (val) => val != _passController.text ? "Passwords don't match" : null,
                      ),
                      const SizedBox(height: 15),

                      // Terms and Conditions
                      Row(
                        children: [
                          SizedBox(
                            height: 24, width: 24,
                            child: Checkbox(
                              value: _isAgreed,
                              activeColor: solidSage,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                              onChanged: (val) => setState(() => _isAgreed = val!),
                            ),
                          ),
                          const SizedBox(width: 10),
                          const Expanded(
                            child: Text(
                              "I agree to the Terms and Privacy Policy",
                              style: TextStyle(color: darkMocha, fontSize: 12),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 25),

                      // Sign Up Button
                      SizedBox(
                        width: double.infinity,
                        height: 55,
                        child: ElevatedButton(
                          onPressed: _submitForm,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: sunsetOrange,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                          ),
                          child: const Text(
                            "Sign Up",
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),

                // Login Link
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Already have an account? ", style: TextStyle(color: darkMocha, fontSize: 14)),
                    TextButton(
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => const LoginScreen()));
                      },
                      child: const Text(
                          "Log In",
                          style: TextStyle(color: sunsetOrange, fontWeight: FontWeight.bold, fontSize: 14)
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInputField({
    required String label,
    required String hint,
    required IconData icon,
    bool isPassword = false,
    bool obscureText = false,
    TextEditingController? controller,
    String? Function(String?)? validator,
    VoidCallback? onToggle,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 6),
          child: Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.bold, color: darkMocha, fontSize: 13),
          ),
        ),
        TextFormField(
          controller: controller,
          obscureText: obscureText,
          validator: validator,
          cursorColor: solidSage,
          style: const TextStyle(fontSize: 14, color: darkMocha),
          decoration: InputDecoration(
            prefixIcon: Icon(icon, color: solidSage, size: 20),
            hintText: hint,
            hintStyle: TextStyle(color: darkMocha.withOpacity(0.3), fontSize: 13),
            filled: true,
            fillColor: softCream.withOpacity(0.5),
            suffixIcon: isPassword ? IconButton(
              icon: Icon(obscureText ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                  color: solidSage, size: 18),
              onPressed: onToggle,
            ) : null,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide(color: solidSage.withOpacity(0.1)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: const BorderSide(color: solidSage, width: 1.5),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: const BorderSide(color: Colors.redAccent, width: 1),
            ),
          ),
        ),
      ],
    );
  }
}