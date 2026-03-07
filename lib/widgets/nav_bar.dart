import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class NavBar extends StatefulWidget {
  final String username;
  const NavBar({super.key, required this.username});

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {
  @override
  Widget build(BuildContext context) {
    final String name = widget.username;
    final int hour = DateTime.now().hour;

    final bool isDay = hour >= 6 && hour < 18;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Container(
        height: 80,
        width: double.infinity,

        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: const LinearGradient(
            colors: [Color(0xffFF8FA3), Color(0xffFF5C8A)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),

          boxShadow: [
            BoxShadow(
              color: Colors.pink.withOpacity(0.35),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),

        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              /// User Greeting
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Hi, $name 👋",
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      fontFamily: "Header",
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 4),

                  const Text(
                    "Stay safe today",
                    style: TextStyle(
                      fontSize: 12,
                      fontFamily: "Header",
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),

              const Spacer(),

              /// Day / Night Animation
              SizedBox(
                height: 65,
                width: 65,
                child: isDay
                    ? Lottie.asset("assets/lottie/Suncloud.json", repeat: true)
                    : Lottie.asset(
                        "assets/lottie/NightTime.json",
                        repeat: true,
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
