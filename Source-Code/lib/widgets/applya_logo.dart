import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Reusable APPLYA logo badge and app name lockup.
class ApplyaLogo extends StatelessWidget {
  const ApplyaLogo({
    super.key,
    this.iconSize = 30,
    this.inverted = false,
    this.showTagline = true,
    this.crossAxisAlignment = CrossAxisAlignment.center,
  });

  final double iconSize;
  final bool inverted;
  final bool showTagline;
  final CrossAxisAlignment crossAxisAlignment;

  @override
  Widget build(BuildContext context) {
    final badgeSize = iconSize * 2.0;
    final titleColor = inverted ? Colors.white : AppTheme.deepBlue;
    final subtitleColor =
        inverted ? Colors.white.withValues(alpha: 0.88) : AppTheme.textMuted;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: crossAxisAlignment,
      children: [
        Container(
          width: badgeSize,
          height: badgeSize,
          decoration: BoxDecoration(
            gradient: inverted
                ? LinearGradient(
                    colors: [
                      Colors.white.withValues(alpha: 0.28),
                      Colors.white.withValues(alpha: 0.12),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  )
                : const LinearGradient(
                    colors: [Color(0xFF2563EB), AppTheme.deepBlue],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
            borderRadius: BorderRadius.circular(badgeSize * 0.3),
            border: inverted
                ? Border.all(color: Colors.white.withValues(alpha: 0.35))
                : null,
            boxShadow: inverted
                ? null
                : [
                    BoxShadow(
                      color: AppTheme.primaryBlue.withValues(alpha: 0.24),
                      blurRadius: 16,
                      offset: const Offset(0, 8),
                    ),
                  ],
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Icon(
                Icons.shield_outlined,
                color: Colors.white.withValues(alpha: 0.28),
                size: iconSize * 1.4,
              ),
              Icon(
                Icons.assignment_turned_in_rounded,
                color: Colors.white,
                size: iconSize,
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Text(
          'APPLYA',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.6,
            color: titleColor,
          ),
        ),
        if (showTagline) ...[
          const SizedBox(height: 4),
          Text(
            'Government Services Application Organizer',
            textAlign: crossAxisAlignment == CrossAxisAlignment.center
                ? TextAlign.center
                : TextAlign.start,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: subtitleColor,
            ),
          ),
        ],
      ],
    );
  }
}
