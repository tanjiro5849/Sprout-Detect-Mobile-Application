import 'package:flutter/material.dart';
import 'login_screen.dart';

class RoleScreen extends StatelessWidget {
  const RoleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Image.asset(
                'assets/images/sprout_logo.png',
                width: 115,
                height: 75,
                fit: BoxFit.contain,
              ),

              const SizedBox(height: 35),

              const Text(
                'A little work.\nA lot of possibility.',
                style: TextStyle(
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF155D43),
                ),
              ),

              const SizedBox(height: 15),

              const Text(
                'Good people. Local opportunities.\nWhat brings you to Sprout?',
              ),

              const SizedBox(height: 25),

              roleCard(
                context,
                '01 / JOB SEEKERS',
                'Find a job',
                'Find flexible shifts, apply and track your next opportunity.',
                'Job Seeker',
                true,
              ),

              const SizedBox(height: 15),

              roleCard(
                context,
                '02 / EMPLOYERS',
                'Hire staff',
                'Post vacancies and meet the people who help you grow.',
                'Employer',
                false,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget roleCard(
    BuildContext context,
    String number,
    String title,
    String description,
    String role,
    bool selected,
  ) {
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: selected ? const Color(0xFF155D43) : Colors.white,
        border: Border.all(color: const Color(0xFF155D43)),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Text(
            number,
            style: TextStyle(
              color: selected ? Colors.white : const Color(0xFF155D43),
              fontSize: 11,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            title,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: selected ? Colors.white : const Color(0xFF155D43),
            ),
          ),

          const SizedBox(height: 8),

          Text(
            description,
            style: TextStyle(
              color: selected ? Colors.white : const Color(0xFF155D43),
              fontSize: 13,
            ),
          ),

          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => LoginScreen(role: role),
                ),
              );
            },
            child: Text(
              'Continue to $role login →',
              style: TextStyle(
                color: selected ? Colors.white : const Color(0xFF155D43),
              ),
            ),
          ),
        ],
      ),
    );
  }
}