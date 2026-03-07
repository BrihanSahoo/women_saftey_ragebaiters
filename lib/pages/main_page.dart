import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:women_saftey/pages/add_friends.dart';
import 'package:women_saftey/pages/ai_chat.dart';
import 'package:women_saftey/pages/contact_page.dart';
import 'package:women_saftey/pages/home_page.dart';
import 'package:women_saftey/pages/online_fir.dart';
import 'package:women_saftey/widgets/map_container.dart';
import 'package:women_saftey/widgets/nav_bar.dart';

class MainPage extends StatefulWidget {
  final String username;
  const MainPage({super.key, required this.username});

  @override
  State<MainPage> createState() => _HomePageState();
}

class _HomePageState extends State<MainPage> {
  final hour = DateTime.now().hour;
  int index = 0;
  GlobalKey<CurvedNavigationBarState> _bottomNavigationKey = GlobalKey();
  late List<Widget> screens;

  final items = <Widget>[
    Icon(Icons.home, size: 30, color: Colors.pink),
    Icon(Icons.phone, size: 30, color: Colors.pink),
    Icon(Icons.chat, size: 30, color: Colors.pink),
    Icon(Icons.person_add_alt, size: 30, color: Colors.pink),
    Icon(Icons.report, size: 30, color: Colors.pink),
  ];

  void initState() {
    super.initState();
    screens = [
      HomePage(username: widget.username),
      ContactPage(),
      AiChat(roomId: "1234", username: "brihan"),
      AddFriends(),
      OnlineFir(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: (hour >= 6 && hour < 18)
          ? Colors.pink
          : const Color.fromARGB(255, 25, 19, 131),
      body: SafeArea(child: screens[index]),

      bottomNavigationBar: SafeArea(
        child: Theme(
          data: Theme.of(context).copyWith(
            iconTheme: IconThemeData(
              color: (hour >= 6 && hour < 18)
                  ? Colors.pink
                  : Colors.blue.shade800,
            ),
          ),
          child: CurvedNavigationBar(
            height: 60,
            animationDuration: Duration(milliseconds: 300),
            animationCurve: Curves.easeInOut,
            backgroundColor: (hour >= 6 && hour < 18)
                ? Colors.pink
                : const Color.fromARGB(255, 3, 27, 54),
            key: _bottomNavigationKey,
            items: items,
            index: index,
            onTap: (index) {
              setState(() {
                this.index = index;
              });
            },
          ),
        ),
      ),
    );
  }
}
