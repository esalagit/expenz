import 'package:expenz/constans/colors.dart';
import 'package:expenz/data/onboarding_data.dart';
import 'package:expenz/screens/onboarding/front_page.dart';
import 'package:expenz/screens/onboarding/shared_onboarding_screen.dart';
import 'package:expenz/screens/user_data_screen.dart';
import 'package:expenz/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  bool showDetailsPage = false;
  final PageController _controller = PageController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                PageView(
                  controller: _controller,
                  onPageChanged: (index) {
                    setState(() {
                      showDetailsPage = index == 3;
                    });
                  },
                  children: [
                    FrontPage(),
                    SharedOnboardingScreen(
                      image: OnboardingData.onboardingDetails[0].image,
                      title: OnboardingData.onboardingDetails[0].title,
                      description:
                          OnboardingData.onboardingDetails[0].description,
                    ),
                    SharedOnboardingScreen(
                      image: OnboardingData.onboardingDetails[1].image,
                      title: OnboardingData.onboardingDetails[1].title,
                      description:
                          OnboardingData.onboardingDetails[1].description,
                    ),
                    SharedOnboardingScreen(
                      image: OnboardingData.onboardingDetails[2].image,
                      title: OnboardingData.onboardingDetails[2].title,
                      description:
                          OnboardingData.onboardingDetails[2].description,
                    ),
                  ],
                ),
                Container(
                  alignment: Alignment(0, 0.75),
                  child: SmoothPageIndicator(
                    controller: _controller,

                    count: 4,
                    effect: SwapEffect(
                      type: SwapType.yRotation,
                      activeDotColor: kMainColor,
                      dotColor: kLightGrey,
                    ),
                  ),
                ),

                Positioned(
                  bottom: 20,
                  left: 0,
                  right: 0,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child:
                        !showDetailsPage
                            ? GestureDetector(
                              onTap: () {
                                _controller.animateToPage(
                                  _controller.page!.toInt() + 1,
                                  duration: Duration(microseconds: 400),
                                  curve: Curves.easeInOut,
                                );
                              },
                              child: CustomButton(
                                btnText: 'Next',
                                btnColor: kMainColor,
                              ),
                            )
                            : GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => UserDataScreen(),
                                  ),
                                );
                              },
                              child: CustomButton(
                                btnText:
                                    showDetailsPage ? "GetStarted" : 'Next',
                                btnColor: kMainColor,
                              ),
                            ),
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
