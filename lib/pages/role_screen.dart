
import 'package:material_ui/material_ui.dart';
import 'login_screen.dart';

class RoleScreen extends StatelessWidget {
  const RoleScreen({super.key});

  static const Color green = Color(0xFF2ECC71);
  static const Color darkGreen = Color(0xFF14532D);
  static const Color background = Color(0xFFFFFFFF);
  static const Color lightGreen = Color(0xFFE8F8EE);
  static const Color grey = Color(0xFF64748B);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Logo and Help
                Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                  children: [
                    Image.asset(
                      'assets/images/sprout_logo.png',
                      width: 95,
                      height: 45,
                      fit: BoxFit.contain,
                    ),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: lightGreen,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'Need help?',
                        style: TextStyle(
                          color: darkGreen,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                // Main Heading
                const Text(
                  'A little work.\nA lot of possibility.',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w800,
                    color: darkGreen,
                    height: 1.2,
                  ),
                ),

                const SizedBox(height: 12),

                // Subtitle
                const Text(
                  'Good people. Local opportunities.\n'
                  'What brings you to Sprout?',
                  style: TextStyle(
                    fontSize: 14,
                    color: grey,
                    height: 1.6,
                  ),
                ),

                const SizedBox(height: 22),

                // Workplace Image
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.asset(
                    'assets/images/cafe_image.png',
                    width: double.infinity,
                    height: 170,
                    fit: BoxFit.cover,
                  ),
                ),

                const SizedBox(height: 25),

                // Job Seeker Card
                roleCard(
                  context,
                  title: 'Find a job',
                  description:
                      'Find flexible shifts, apply and track your next opportunity.',
                  role: 'Job Seeker',
                  icon: Icons.search_rounded,
                  selected: true,
                ),

                const SizedBox(height: 15),

                // Employer Card
                roleCard(
                  context,
                  title: 'Hire staff',
                  description:
                      'Post vacancies and meet the people who will help you grow.',
                  role: 'Employer',
                  icon: Icons.storefront_outlined,
                  selected: false,
                ),

                const SizedBox(height: 35),

                // Footer
                const Center(
                  child: Padding(
                    padding: EdgeInsets.only(bottom: 20),
                    child: Text(
                      'By continuing, you agree to our Terms of service\n'
                      'and Privacy policy.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 11,
                        color: grey,
                        height: 1.6,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Role Card Widget
  Widget roleCard(
    BuildContext context, {
    required String title,
    required String description,
    required String role,
    required IconData icon,
    required bool selected,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: selected ? darkGreen : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: selected
              ? darkGreen
              : const Color(0xFFE5E7EB),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon and Text
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: selected
                      ? const Color(0xFF267044)
                      : lightGreen,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  icon,
                  color: selected ? Colors.white : green,
                  size: 25,
                ),
              ),

              const SizedBox(width: 14),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                        color: selected
                            ? Colors.white
                            : darkGreen,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      description,
                      style: TextStyle(
                        fontSize: 12,
                        color: selected
                            ? const Color(0xFFDCE9E1)
                            : grey,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 15),

          // Continue Button
          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      LoginScreen(role: role),
                ),
              );
            },
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              minimumSize: const Size(0, 35),
              tapTargetSize:
                  MaterialTapTargetSize.shrinkWrap,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Continue to ${role.toLowerCase()} login',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: selected ? green : darkGreen,
                    ),
                  ),
                ),

                Icon(
                  Icons.arrow_forward_rounded,
                  size: 20,
                  color: selected ? green : darkGreen,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
