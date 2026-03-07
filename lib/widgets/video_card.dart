import 'package:flutter/material.dart';

class VideoCard extends StatefulWidget {
  final String image;
  final double height;
  final double width;
  const VideoCard({super.key, required this.image,required this.height,required this.width});

  @override
  State<VideoCard> createState() => _VideoCardState();
}

class _VideoCardState extends State<VideoCard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height:widget.height,
      width:widget.width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
      ),
      child:Image.network(widget.image,fit:BoxFit.cover,),
    );
  }
}
