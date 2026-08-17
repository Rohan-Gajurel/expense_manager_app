import 'package:flutter/material.dart';

class ScreenHeader extends StatelessWidget {
  final String title;
  final VoidCallback? onMenuPressed;

  const ScreenHeader({Key? key, required this.title, this.onMenuPressed})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        left: 20.0,
        right: 20.0,
        top: 16.0,
        bottom: 20.0,
      ),
      child: Row(
        children: [
          Spacer(),
          Text(
            title,
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          Spacer(),
          if (onMenuPressed != null)
            IconButton(
              icon: Icon(Icons.menu_outlined, color: Colors.black54),
              onPressed: onMenuPressed,
            ),
        ],
      ),
    );
  }
}
