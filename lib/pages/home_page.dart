import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_phone_direct_caller/flutter_phone_direct_caller.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shake/shake.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:women_saftey/widgets/extra_feature_button.dart';
import 'package:women_saftey/widgets/nav_bar.dart';
import 'package:women_saftey/widgets/time_widget.dart';
import 'package:women_saftey/widgets/video_card.dart';
import 'package:women_saftey/widgets/youtube_video.dart';


class HomePage extends StatefulWidget {
  final String username;

  const HomePage({super.key, required this.username});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late ShakeDetector _shakeDetector;
  late PageController _controller;
  

  int _currentPage = 0;

  Timer? _timer;

  /// Emergency Features
  final Map<String, String> features = {
    "Police": "assets/icons/police.png",
    "Hospital": "assets/icons/hospital.png",
    "Pharmacy": "assets/icons/pharmacy.png",
    "Ambulance": "assets/icons/ambulance.png",
    "Taxi": "assets/icons/taxi.png",
  };

  void callPolice() async{
    final Uri phoneUri = Uri(
      scheme: 'tel',
      path: '100',
    );

    if (await canLaunchUrl(phoneUri)) {
      await launchUrl(phoneUri);
    } else {
      throw 'Could not launch $phoneUri';
    }
  }

  // Self defence
  final Map<String, String> selfDefence = {
    "https://media.istockphoto.com/id/1323056499/photo/intructor-defending-himself-during-boxing-training-at-the-gym.jpg?s=2048x2048&w=is&k=20&c=pS0aYQxbZE9aRyRckMPhWFHhBX_zUa07PL5Xeo12oTY=":
        "https://www.youtube.com/watch?v=k9Jn0eP-ZVg",
    "https://media.istockphoto.com/id/1192470049/photo/karate-kid.jpg?s=2048x2048&w=is&k=20&c=6ZUbPrf1Y5g02Egv2tckfQIYkMGTvLafE_8eu9XpdPU=":
        "https://www.youtube.com/watch?v=CHCccWHQthE",

    "https://media.istockphoto.com/id/1451569554/photo/senior-woman-performing-chin-strike-during-self-defence-training.jpg?s=2048x2048&w=is&k=20&c=h3xcvdS3Bb47HWfm0q_nvBwrSwLT4DpbNww5pk5lJP0=":
        "https://www.youtube.com/watch?v=fuv97A6_tCo",
  };

  @override
  void initState() {
    super.initState();
    _controller = PageController(viewportFraction: 0.85);
    autoScroll();

    /// Shake Detection for SOS
    _shakeDetector = ShakeDetector.autoStart(
      shakeThresholdGravity: 2.7,
      onPhoneShake: (event) {
        _triggerSOS();
      },
    );
  }

  void autoScroll() {
    _timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (!_controller.hasClients) return;

      if (_currentPage < features.length - 1) {
        _currentPage++;
      } else {
        _currentPage = 0;
      }

      _controller.animateToPage(
        _currentPage,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _shakeDetector.stopListening();
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  Future<Position> _getCurrentLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Location service is disbled');
    }
    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location premission denied');
      }
    }

    return await Geolocator.getCurrentPosition();
  }

  void _triggerSOS() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildSOSSheet(),
    );
  }

  /// SOS Bottom Sheet
  Widget _buildSOSSheet() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.warning_amber_rounded, size: 60, color: Colors.red),

          const SizedBox(height: 10),

          const Text(
            "Emergency Alert",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 8),

          const Text(
            "Do you want to send an SOS alert to your emergency contacts?",
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 20),

          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("Cancel"),
                ),
              ),

              const SizedBox(width: 15),

              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                  ),
                  onPressed: () async {
                    double lon;
                    double lat;
                    _getCurrentLocation().then((value) {
                      lat = value.latitude;
                      lon = value.longitude;
                    });
                    Navigator.pop(context);
                    await FlutterPhoneDirectCaller.callNumber("7602828033");

                    _showSnack("SOS Sent Successfully!");
                  },
                  child: const Text("Send SOS"),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Snackbar Helper
  void _showSnack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  /// Share Location
  void _shareLocation() {
    _showSnack("Location Shared!");
  }

  @override
  Widget build(BuildContext context) {
    final hour = DateTime.now().hour;
    final bool isDay = hour >= 6 && hour < 18;

    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.redAccent,
        icon: const Icon(Icons.sos, color: Colors.white),
        label: const Text("SOS", style: TextStyle(fontWeight: FontWeight.bold)),
        onPressed: _triggerSOS,
      ),

      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: isDay
                ? [Colors.white, const Color(0xffF1F4FF)]
                : [Colors.indigo.shade900, Colors.black],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),

        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              /// NAV BAR
              NavBar(username: widget.username),

              const SizedBox(height: 10),

              /// TIME
              const TimeWidget(),

              const SizedBox(height: 20),

              /// LOCATION CARD
              _buildLocationCard(isDay),

              const SizedBox(height: 25),

              /// MAP PREVIEW
              _buildMapSection(),

              const SizedBox(height: 25),

              /// FEATURES
              _buildSectionTitle("Explore LiveSafe", isDay),

              _buildFeatureList(),

              const SizedBox(height: 25),

              /// MORE
              _buildSectionTitle("Quick Actions", isDay),

              _buildQuickActions(isDay),

              const SizedBox(height: 30),

              // SELF DEFENCE
              _buildSectionTitle("Self defence", isDay),
              _selfDefence(),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  /// SECTION TITLE
  Widget _buildSectionTitle(String title, bool isDay) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: isDay ? Colors.black : Colors.pink,
        ),
      ),
    );
  }

  /// LOCATION CARD
  Widget _buildLocationCard(bool isDay) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            const Icon(Icons.location_on, color: Colors.blue, size: 32),

            const SizedBox(width: 12),

            const Expanded(
              child: Text(
                "Share your live location with trusted contacts",
                style: TextStyle(fontSize: 15, color: Colors.pink),
              ),
            ),

            ElevatedButton.icon(
              onPressed: _shareLocation,
              icon: const Icon(Icons.share_location),
              label: const Text("Share"),
            ),
          ],
        ),
      ),
    );
  }

  /// MAP SECTION
  Widget _buildMapSection() {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 10,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset("assets/icons/map.png", fit: BoxFit.cover),

            Container(color: Colors.black.withOpacity(0.2)),

            const Center(
              child: Text(
                "Live Location Map",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// FEATURE LIST
  Widget _buildFeatureList() {
    return SizedBox(
      height: 90,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: features.length,
        itemBuilder: (context, index) {
          final entry = features.entries.elementAt(index);

          return Padding(
            padding: const EdgeInsets.only(right: 15),
            child: ExtraFeatureButton(
              height: 70,
              width: 70,
              link: entry.value,
              name: entry.key,
            ),
          );
        },
      ),
    );
  }

  /// QUICK ACTIONS
  Widget _buildQuickActions(bool isDay) {
    return GridView.count(
      crossAxisCount: 3,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      children: [
        _actionTile("Fake Call", Icons.call, isDay),
        _actionTile("Voice Rec", Icons.mic, isDay),
        _actionTile("Contacts", Icons.people, isDay),
        _actionTile("Report", Icons.report, isDay),
        _actionTile("Helpline", Icons.phone, isDay),
        _actionTile("Settings", Icons.settings, isDay),
      ],
    );
  }

  /// ACTION TILE
  Widget _actionTile(String title, IconData icon, bool isDay) {
    return InkWell(
      borderRadius: BorderRadius.circular(15),
      onTap: () async{
        _showSnack("$title clicked");
        
      },
      child: Ink(
        decoration: BoxDecoration(
          color: Colors.blue.shade50,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 28, color: Colors.blue),

            const SizedBox(height: 8),

            Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.w500,
                color: isDay ? Colors.black : Colors.blue,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // SELF DEFENCE
  Widget _selfDefence() {
    return SizedBox(
      height: 150,
      child: PageView.builder(
        controller: _controller,
        itemCount: selfDefence.length,

        onPageChanged: (index) {
          _currentPage = index;
        },

        itemBuilder: (context, index) {
          final entry = selfDefence.entries.elementAt(index);

          return Padding(
            padding: const EdgeInsets.only(right: 15),
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => YoutubeVideo(link: entry.value),
                  ),
                );
              },
              child: VideoCard(image: entry.key, height: 100, width: 200),
            ),
          );
        },
      ),
    );
  }
}
