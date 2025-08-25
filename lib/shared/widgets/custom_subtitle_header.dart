import 'package:flutter/material.dart';

class CustomSubtitleHeader extends StatelessWidget {
  const CustomSubtitleHeader({
    required this.title,
    required this.icon,
    required this.iconOnPressed,
    required this.seeAllOnPressed,
    super.key,
  });
  final String title;
  final Widget icon;
  final VoidCallback? iconOnPressed;
  final VoidCallback? seeAllOnPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        Row(
          children: [
            IconButton(icon: icon, onPressed: iconOnPressed),
            TextButton(
              onPressed: seeAllOnPressed,
              child: const Text('See All'),
            ),
          ],
        ),
      ],
    );
  }
}
