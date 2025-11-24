import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'custom_cached_network_image.dart';

/// A widget that displays user initials in a circular avatar
/// with support for Arabic and other RTL languages
class ProfileAvatar extends StatelessWidget {
  final String fullName;
  final double size;
  final Color? backgroundColor;
  final Color? textColor;
  final String? imageUrl;

  const ProfileAvatar({
    super.key,
    required this.fullName,
    this.size = 50,
    this.backgroundColor,
    this.textColor,
    this.imageUrl,
  });

  /// Extracts initials from the full name
  /// For Arabic: Takes first character of full name
  /// For other languages: Takes first character of first and last name
  String _getInitials() {
    if (fullName.trim().isEmpty) return '?';

    final trimmedName = fullName.trim();

    // Check if the name contains Arabic characters
    final hasArabic = RegExp(r'[\u0600-\u06FF]').hasMatch(trimmedName);

    if (hasArabic) {
      // For Arabic names, return the first character only
      return trimmedName.characters.first.toUpperCase();
    } else {
      // For non-Arabic names, get first and last name initials
      final names = trimmedName.split(RegExp(r'\s+'));

      if (names.length == 1) {
        // Single name: return first character
        return names[0].characters.first.toUpperCase();
      } else {
        // Multiple names: return first char of first and last name
        final firstInitial = names.first.characters.first;
        final lastInitial = names.last.characters.first;
        return '$firstInitial$lastInitial'.toUpperCase();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // If image URL is provided, show the image
    if (imageUrl != null && imageUrl!.isNotEmpty) {
      return ClipOval(
        child: CircleAvatar(
          radius: size / 2,
          backgroundColor:
              backgroundColor ??
              Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.1),
          child: CustomCachedNetworkImage(
            width: size,
            height: size,
            imageUrl: imageUrl!,
            fit: BoxFit.cover,
          ),
        ),
      );
    }

    // Show initials
    return CircleAvatar(
      radius: size / 2,
      backgroundColor:
          backgroundColor ??
          Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.1),
      child: Text(
        _getInitials(),
        style: GoogleFonts.robotoSerif(
          color: textColor ?? Theme.of(context).colorScheme.onSurface,
          fontSize: size * 0.4,
          fontWeight: FontWeight.normal,
        ),
      ),
    );
  }
}
