import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_phone_direct_caller/flutter_phone_direct_caller.dart';

class CallButton extends StatefulWidget {
  final String name;
  final String number;
  const CallButton({super.key, required this.name, required this.number});

  @override
  State<CallButton> createState() => _CallButtonState();
}

class _CallButtonState extends State<CallButton> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.blue.shade100,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        splashColor:Colors.white,
        leading: CircleAvatar(
            radius: 24,
            backgroundColor: Colors.pink,
            child: Text(
              widget.name[0].toUpperCase(),
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ),
      
        style:ListTileStyle.drawer,
        title: Text(widget.name),
        subtitle: Text(
            widget.number,
            style: TextStyle(
              color: Colors.grey.shade600,
            ),
          ),
        trailing: TextButton(
          style: TextButton.styleFrom(
            backgroundColor: Colors.pink, // Background color
            foregroundColor: Colors.white, // Text color
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          ),
          child: Text("call"),
          onPressed: () async {
            await FlutterPhoneDirectCaller.callNumber(widget.number);
          },
        ),
      ),
    );
  }
}
