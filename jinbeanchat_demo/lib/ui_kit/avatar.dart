import 'package:flutter/material.dart';

class Avatar extends StatelessWidget {
  final String? name;
  final String? imageUrl;
  final double radius;
  const Avatar({Key? key, this.name, this.imageUrl, this.radius = 20})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (imageUrl != null && imageUrl!.isNotEmpty) {
      return CircleAvatar(
        radius: radius,
        backgroundImage: NetworkImage(imageUrl!),
      );
    }
    return CircleAvatar(
      radius: radius,
      child: name != null ? Text(name![0]) : const Icon(Icons.person),
    );
  }
}
