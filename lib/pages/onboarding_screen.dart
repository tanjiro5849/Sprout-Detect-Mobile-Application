
import 'package:material_ui/material_ui.dart';
import 'role_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() =>
      _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController controller = PageController();
  int currentPage = 0;

  static const Color bg = Color(0xFFFFFFFF);
  static const Color green = Color(0xFF2ECC71);
  static const Color darkGreen = Color(0xFF14532D);
  static const Color grey = Color(0xFF64748B);

  final titles = [
    'Your Future.\nYour Opportunity.',
    'Discover Your\nNext Move.',
    'Build Your\nOwn Journey.',
  ];

  final descriptions = [
    'Find flexible jobs that match your skills, interests, and lifestyle.',
    'Explore opportunities around you and connect with the right employers.',
    'Apply smarter, track your progress, and grow your career with Sprout.',
  ];

  final images = [
    'assets/images/onboarding_work.png',
    'assets/images/onboarding_teamwork.png',
    'assets/images/onboarding_notifications.png',
  ];

  void nextPage() {
    if (currentPage < 2) {
      controller.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const RoleScreen(),
        ),
      );
    }
  }

  void skipPage() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const RoleScreen(),
      ),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 15,
              ),
              child: Row(
                children: [
                  Image.asset(
                    'assets/images/sprout_logo.png',
                    width: 65,
                    height: 45,
                  ),

                  const Spacer(),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE8F8EE),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Text(
                      '0${currentPage + 1} / 03',
                      style: const TextStyle(
                        color: darkGreen,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  TextButton(
                    onPressed: skipPage,
                    child: const Text(
                      'Skip',
                      style: TextStyle(
                        color: grey,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Main Pages
            Expanded(
              child: PageView.builder(
                controller: controller,
                itemCount: 3,
                onPageChanged: (index) {
                  setState(() {
                    currentPage = index;
                  });
                },
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                    ),
                    child: Column(
                      mainAxisAlignment:
                          MainAxisAlignment.center,
                      children: [
                        // Image
                        Expanded(
                          flex: 5,
                          child: Image.asset(
                            images[index],
                            fit: BoxFit.contain,
                            width: double.infinity,
                          ),
                        ),

                        const SizedBox(height: 20),

                        // Title
                        Text(
                          titles[index],
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: darkGreen,
                            fontSize: 30,
                            fontWeight: FontWeight.w800,
                            height: 1.2,
                          ),
                        ),

                        const SizedBox(height: 15),

                        // Description
                        Text(
                          descriptions[index],
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: grey,
                            fontSize: 14,
                            height: 1.7,
                          ),
                        ),

                        const SizedBox(height: 25),

                        // Brand
                        const Row(
                          mainAxisAlignment:
                              MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.eco_rounded,
                              color: green,
                              size: 16,
                            ),

                            SizedBox(width: 8),

                            Text(
                              'GROW WITH SPROUT',
                              style: TextStyle(
                                color: green,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 2,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 15),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Bottom Section
            Padding(
              padding: const EdgeInsets.fromLTRB(
                24, 15, 24, 25,
              ),
              child: Column(
                children: [
                  // Progress
                  Row(
                    children: List.generate(3, (index) {
                      return Expanded(
                        child: AnimatedContainer(
                          duration: const Duration(
                            milliseconds: 300,
                          ),
                          margin: const EdgeInsets.symmetric(
                            horizontal: 4,
                          ),
                          height: 4,
                          decoration: BoxDecoration(
                            color: currentPage == index
                                ? green
                                : const Color(0xFFE5E7EB),
                            borderRadius:
                                BorderRadius.circular(20),
                          ),
                        ),
                      );
                    }),
                  ),

                  const SizedBox(height: 22),

                  // Continue Button
                  SizedBox(
                    width: double.infinity,
                    height: 58,
                    child: ElevatedButton(
                      onPressed: nextPage,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: green,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(18),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment:
                            MainAxisAlignment.center,
                        children: [
                          Text(
                            currentPage == 2
                                ? 'Get Started'
                                : 'Continue',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),

                          const SizedBox(width: 12),

                          const Icon(
                            Icons.arrow_forward_rounded,
                            size: 20,
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  const Text(
                    'YOUR NEXT CHAPTER STARTS HERE',
                    style: TextStyle(
                      color: Color(0xFF94A3B8),
                      fontSize: 9,
                      letterSpacing: 2,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
