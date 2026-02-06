import 'package:flutter/material.dart';
import 'package:flutter_application_2/onboarding_screen_two.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int index = 0;
  void changePage() {
    index++;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(backgroundColor: Colors.blue),
      body: SafeArea(
        child: Center(
          child: Padding(
            // padding: const EdgeInsets.fromLTRB(17, 0, 17, 0),
            padding: EdgeInsets.symmetric(horizontal: 17),
            // padding: EdgeInsets.all(100),
            child: Column(
              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Use RichText Instead of Row
                    Row(
                      children: [
                        Text(
                          (index + 1).toString(),
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 18,
                          ),
                        ),
                        Text(
                          '/3',
                          style: TextStyle(
                            fontSize: 18,
                            color: Color(0xffA0A0A1),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      'Skip',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xffC80F0F),
                      ),
                    ),
                  ],
                ),
                Spacer(),
                Image.asset('assets/onboarding1.png'),
                Text(
                  'Choose Product',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900),
                ),
                SizedBox(height: 10),
                Text(
                  'Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit.',
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xffA8A8A9),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox.shrink(),
                    Row(
                      spacing: 10,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: Color(0xff17223B),
                            borderRadius: BorderRadius.circular(50),
                          ),
                          height: 8,
                          width: 40,
                        ),
                        Container(
                          height: 10,
                          width: 10,
                          decoration: BoxDecoration(
                            color: Color(0xff17223B).withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(50),
                          ),
                        ),
                        Container(
                          height: 10,
                          width: 10,
                          decoration: BoxDecoration(
                            color: Color(0xff17223B).withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(50),
                          ),
                        ),
                      ],
                    ),
                    GestureDetector(
                      onTap: () {
                        // changePage();
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => OnboardingScreenTwo(),
                          ),
                        );
                      },
                      child: Text(
                        'Next',
                        style: TextStyle(
                          color: Color(0xffF83758),
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
