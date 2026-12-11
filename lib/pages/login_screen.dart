import 'package:flutter/material.dart';
import 'signup_screen.dart';
import 'dashboard.dart';

class LoginScreen extends StatelessWidget {
  final String role;

  LoginScreen({super.key, required this.role});

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Image.asset(
                'assets/images/sprout_logo.png',
                width: 110,
                height: 75,
              ),

              const SizedBox(height: 20),

              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('← Choose role'),
              ),

              const SizedBox(height: 20),

              const Text(
                'Your next chapter\nstarts here.',
                style: TextStyle(
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF155D43),
                ),
              ),

              const SizedBox(height: 12),

              const Text('Welcome back. Log in to find flexible work.'),

              const SizedBox(height: 25),

              const Text('Email address'),

              const SizedBox(height: 8),

              TextField(
                controller: emailController,
                decoration: InputDecoration(
                  hintText: 'Enter your email',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              const SizedBox(height: 18),

              const Text('Password'),

              const SizedBox(height: 8),

              TextField(
                controller: passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  hintText: 'Enter your password',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              Row(
                children: [
                  const Text('✓ Remember me'),
                  const Spacer(),
                  TextButton(
                    onPressed: () {},
                    child: const Text('Forgot password?'),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF155D43),
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const Dashboard(),
                      ),
                    );
                  },
                  child: Text(
                    role == 'Employer'
                        ? 'Log in to hire staff →'
                        : 'Log in to find work →',
                  ),
                ),
              ),

              const SizedBox(height: 12),

              SizedBox(
                width: double.infinity,
                height: 48,
                child: OutlinedButton(
                  onPressed: () {},
                  child: const Text('Continue with Google'),
                ),
              ),

              const SizedBox(height: 15),

              Center(
                child: TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SignupScreen(role: role),
                      ),
                    );
                  },
                  child: Text(
                    'New to Sprout? Create $role account',
                    style: const TextStyle(
                      color: Color(0xFF155D43),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}