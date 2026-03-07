import 'package:flutter/material.dart';
import 'package:women_saftey/pages/live_safe_page.dart';

class ExtraFeatureButton extends StatefulWidget {
  final double height;
  final double width;
  final String link;
  final String name;
  const ExtraFeatureButton({
    super.key,
    required this.height,
    required this.width,
    required this.link,
    required this.name,
  });

  @override
  State<ExtraFeatureButton> createState() => _ExtraFeatureButtonState();
}

class _ExtraFeatureButtonState extends State<ExtraFeatureButton> {
  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 6,
      borderRadius: BorderRadius.circular(16),
      shadowColor: Colors.black54,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => LiveSafePage(name: widget.name,link: widget.link,),
            ),
          );
        },
        child: Container(
          width: widget.width,
          height: widget.height,
          padding: EdgeInsets.all(2),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                widget.link,
                height: widget.height * 0.5,
                width: widget.width * 0.5,
              ),
              Text(
                widget.name,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 10),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
