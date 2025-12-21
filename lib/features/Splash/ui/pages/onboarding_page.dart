import 'package:flutter/material.dart';
import 'package:i_store/core/config/app_config.dart';
import 'package:i_store/core/di/service_locator.dart';
import 'package:i_store/core/navigation/navigation_service.dart';
import 'package:i_store/core/widgets/size_widgets.dart';
import 'package:i_store/features/Auth/ui/pages/login_page.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _controller = PageController();
  int _currentIndex = 0;

  final pages = const [
    _OnboardData(
      title: "Select what you love",
      subtitle: "Find the best deals on products you like",
      image: "assets/onboarding/1.png",
    ),
    _OnboardData(
      title: "Make smart payments",
      subtitle: "Fast, secure and simple checkout",
      image: "assets/onboarding/2.png",
    ),
    _OnboardData(
      title: "Fast delivery",
      subtitle: "Get items delivered to your doorstep",
      image: "assets/onboarding/3.png",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: pages.length,
                onPageChanged: (i) => setState(() => _currentIndex = i),
                itemBuilder: (_, i) => _OnboardPage(data: pages[i]),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(24),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () async {
                        final isLastPage = _currentIndex == pages.length - 1;

                        if (isLastPage) {
                          await getIt<AppConfig>().setOnboardingCompleted();
                          getIt<NavigationService>().pushAndRemoveUntil(
                            const LoginPage(),
                          );
                        } else {
                          _controller.nextPage(
                            duration: const Duration(milliseconds: 350),
                            curve: Curves.easeOut,
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        minimumSize: const Size.fromHeight(52),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: Text(
                        _currentIndex == pages.length - 1
                            ? "Get Started"
                            : "Next",
                      ),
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

class _OnboardPage extends StatelessWidget {
  final _OnboardData data;
  const _OnboardPage({required this.data});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(data.image, height: 220),
          verticalSpace(32),
          Text(
            data.title,
            style: Theme.of(
              context,
            ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
          verticalSpace(12),
          Text(
            data.subtitle,
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }
}

class _OnboardData {
  final String title;
  final String subtitle;
  final String image;
  const _OnboardData({
    required this.title,
    required this.subtitle,
    required this.image,
  });
}
