import 'package:flutter/material.dart';

class Avatar extends StatelessWidget {
  final double radius;
  final String url;

  const Avatar({Key? key, required this.radius, required this.url}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: radius, // Définir le rayon
      backgroundImage: url.isNotEmpty
          ? NetworkImage(url)
          : null,
      child: url.isEmpty
          ? FlutterLogo(size: radius)
          : null,
    );
  }
}