import 'package:edu_jp2026_mb_pm/login_screen.dart';
import 'package:edu_jp2026_mb_pm/tuto_screen.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  Animation? opacityAnimation;
  late AnimationController controller;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    iniciarSplash();
  }

  void iniciarSplash() async {
    final prefs = await SharedPreferences.getInstance();
    controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 1),
    )..forward();

    opacityAnimation = TweenSequence([
      TweenSequenceItem(
        tween: Tween(
          begin: 0.0,
          end: 1.0,
        ).chain(CurveTween(curve: Curves.easeOut)),
        weight: 1,
      ),
    ]).animate(controller);
    setState(() {});
    await Future.delayed(Duration(seconds: 2));
    bool entrouAntes = prefs.getBool('entrou') ?? false;
    if (entrouAntes) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginScreen()),
      );
    } else {
      await prefs.setBool('entrou', true);
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => TutoScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('ScholarMatch')),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedBuilder(
                animation: controller,
                builder: (context, child) {
                  return Opacity(
                    opacity: opacityAnimation!.value,
                    child: Image.asset(
                      'assets/splash.png',
                      width: double.maxFinite,
                    ),
                  );
                },
              ),
              Text('Build Your Learning Network'),
            ],
          ),
        ),
      ),
    );
  }
}
