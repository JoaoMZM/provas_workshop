import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:edu_jp2026_mb_pm/login_screen.dart';
import 'package:flutter/material.dart';

class TutoScreen extends StatefulWidget {
  const TutoScreen({super.key});

  @override
  State<TutoScreen> createState() => _TutoScreenState();
}

class _TutoScreenState extends State<TutoScreen> {
  int selectedPage = 0;
  CarouselSliderController controller = CarouselSliderController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => LoginScreen()),
              );
            },
            child: Text('Skip'),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CarouselSlider(
                carouselController: controller,
                items: [
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    spacing: 16,
                    children: [
                      Image.asset(
                        'assets/INC.png',
                        width: double.maxFinite,
                        height: 200,
                      ),
                      Text('Discover Scholars'),
                    ],
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    spacing: 16,
                    children: [
                      Image.asset(
                        'assets/ITNSA.png',
                        width: double.maxFinite,
                        height: 200,
                      ),
                      Text('Join Communities'),
                    ],
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    spacing: 16,
                    children: [
                      Image.asset(
                        'assets/MAD.png',
                        width: double.maxFinite,
                        height: 200,
                      ),
                      Text('Grow Together'),
                    ],
                  ),
                ],
                options: CarouselOptions(
                  height: 300,
                  onPageChanged: (index, reason) {
                    setState(() {
                      selectedPage = index;
                    });
                  },
                ),
              ),
              DotsIndicator(
                dotsCount: 3,
                position: selectedPage.toDouble(),
                decorator: DotsDecorator(
                  color: Colors.grey,
                  activeColor: Colors.blue,
                ),
              ),
              FilledButton(
                onPressed: () {
                  if (selectedPage == 2) {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => LoginScreen()),
                    );
                  } else {
                    setState(() {
                      selectedPage++;
                      controller.nextPage();
                    });
                  }
                },
                child: Text(selectedPage == 2 ? 'Get Started' : 'Next'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
