import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomIconButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String icon;
  final Color iconColor;
  final Color backgroundColor;
  final double size;
  final double padding;
  final VisualDensity visualDensity;
  const CustomIconButton({
    super.key,
    required this.onPressed,
    required this.icon,
    required this.iconColor,
    required this.backgroundColor,
    required this.size,
    this.padding = 10,
    this.visualDensity = VisualDensity.compact,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      icon: SvgPicture.asset(
        icon,
        height: size,
        width: size,
        colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
      ),
      style: IconButton.styleFrom(
        elevation: 0,
        backgroundColor: backgroundColor,
        shape: CircleBorder(),
        minimumSize: Size.zero,
        padding: EdgeInsets.all(padding),
        visualDensity: visualDensity,
      ),
    );
  }
}
