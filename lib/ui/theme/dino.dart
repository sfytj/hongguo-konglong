import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../app_build.dart';
import '../theme/app_theme.dart';

class DinoLogo extends StatelessWidget {
  const DinoLogo({super.key, this.size = 40, this.border = true});
  final double size;
  final bool border;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: border
            ? Border.all(
                color: dark ? Colors.white.withValues(alpha: 0.16) : Dino.ink,
                width: math.max(1.4, size / 26),
              )
            : null,
        boxShadow: [
          BoxShadow(
            color: (dark ? Colors.black : Dino.ink).withValues(alpha: 0.14),
            offset: Offset(0, math.max(1, size / 18)),
            blurRadius: 0,
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Image.asset(
        'assets/brand/logo.png',
        width: size,
        height: size,
        filterQuality: FilterQuality.medium,
      ),
    );
  }
}

class DinoWordmark extends StatelessWidget {
  const DinoWordmark({super.key, this.size = 22, this.tagline = true});
  final double size;
  final bool tagline;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          appName,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: size,
            fontWeight: FontWeight.w900,
            height: 1.1,
            letterSpacing: 0.4,
            color: colors.onSurface,
          ),
        ),
        if (tagline)
          Text(
            '每天都有新剧看',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: size * 0.46,
              fontWeight: FontWeight.w600,
              height: 1.4,
              letterSpacing: 1.6,
              color: colors.onSurfaceVariant,
            ),
          ),
      ],
    );
  }
}

class DinoBrandLockup extends StatelessWidget {
  const DinoBrandLockup({super.key, this.logoSize = 44, this.fontSize = 21});
  final double logoSize;
  final double fontSize;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      DinoLogo(size: logoSize),
      const SizedBox(width: 12),
      Flexible(
        child: DinoWordmark(size: fontSize, tagline: logoSize >= 40),
      ),
    ],
  );
}

class DinoCard extends StatelessWidget {
  const DinoCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(18),
    this.color,
    this.radius = Dino.radius,
    this.border,
    this.shadow = true,
    this.onTap,
  });
  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color? color;
  final double radius;
  final Color? border;
  final bool shadow;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final content = Container(
      padding: padding,
      decoration: BoxDecoration(
        color: color ?? colors.surfaceContainer,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(
          color: border ?? colors.outlineVariant,
          width: 1.6,
        ),
        boxShadow: shadow && !dark
            ? [
                BoxShadow(
                  color: Dino.ink.withValues(alpha: 0.07),
                  offset: const Offset(0, 4),
                  blurRadius: 0,
                ),
              ]
            : null,
      ),
      child: child,
    );
    if (onTap == null) return content;
    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(radius),
        child: content,
      ),
    );
  }
}

class DinoStickerButton extends StatelessWidget {
  const DinoStickerButton({
    super.key,
    required this.icon,
    this.tooltip,
    this.onPressed,
    this.size = 44,
    this.filled = false,
  });
  final IconData icon;
  final String? tooltip;
  final VoidCallback? onPressed;
  final double size;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final button = SizedBox(
      width: size,
      height: size,
      child: Material(
        color: filled ? colors.primaryContainer : colors.surfaceContainer,
        shape: CircleBorder(
          side: BorderSide(
            color: filled ? colors.primary.withValues(alpha: 0.4) : colors.outlineVariant,
            width: 1.5,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onPressed,
          child: Icon(
            icon,
            size: size * 0.46,
            color: filled ? colors.primary : colors.onSurface,
          ),
        ),
      ),
    );
    return DecoratedBox(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: onPressed == null || dark
            ? null
            : [
                BoxShadow(
                  color: Dino.ink.withValues(alpha: 0.10),
                  offset: const Offset(0, 3),
                  blurRadius: 0,
                ),
              ],
      ),
      child: tooltip == null ? button : Tooltip(message: tooltip, child: button),
    );
  }
}

class DinoSectionHead extends StatelessWidget {
  const DinoSectionHead({
    super.key,
    required this.title,
    this.subtitle,
    this.trailing,
  });
  final String title;
  final String? subtitle;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const DinoSpikes(size: 24),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              if (subtitle case final subtitle?)
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
            ],
          ),
        ),
        if (trailing case final trailing?) ...[
          const SizedBox(width: 12),
          trailing,
        ],
      ],
    );
  }
}

class DinoSpikes extends StatelessWidget {
  const DinoSpikes({super.key, this.size = 24});
  final double size;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: size,
    height: size,
    child: CustomPaint(painter: _SpikePainter()),
  );
}

class _SpikePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    final stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.07
      ..strokeJoin = StrokeJoin.round
      ..color = Dino.ink;
    final unit = size.width;
    void spike(double dx, double dy, double w, double h, Color color) {
      final path = Path()
        ..moveTo(dx, dy + h)
        ..quadraticBezierTo(dx + w * 0.1, dy + h * 0.15, dx + w * 0.5, dy)
        ..quadraticBezierTo(dx + w * 0.9, dy + h * 0.15, dx + w, dy + h)
        ..close();
      paint.color = color;
      canvas.drawPath(path, paint);
      canvas.drawPath(path, stroke);
    }

    spike(unit * 0.02, unit * 0.46, unit * 0.44, unit * 0.5, Dino.mint);
    spike(unit * 0.3, unit * 0.2, unit * 0.4, unit * 0.46, Dino.yellow);
    spike(unit * 0.58, unit * 0.44, unit * 0.4, unit * 0.46, Dino.pink);
  }

  @override
  bool shouldRepaint(_SpikePainter oldDelegate) => false;
}

class DinoBadge extends StatelessWidget {
  const DinoBadge({
    super.key,
    required this.label,
    this.color,
    this.foreground,
  });
  final String label;
  final Color? color;
  final Color? foreground;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
    decoration: BoxDecoration(
      color: color ?? Dino.yellow,
      borderRadius: BorderRadius.circular(Dino.pill),
      border: Border.all(color: Dino.ink.withValues(alpha: 0.75), width: 1.3),
    ),
    child: Text(
      label,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontSize: 11.5,
        fontWeight: FontWeight.w800,
        height: 1.2,
        color: foreground ?? Dino.ink,
      ),
    ),
  );
}

class DinoSearchPill extends StatelessWidget {
  const DinoSearchPill({
    super.key,
    required this.hint,
    this.controller,
    this.onTap,
    this.onSubmitted,
    this.trailing,
  });
  final String hint;
  final TextEditingController? controller;
  final VoidCallback? onTap;
  final ValueChanged<String>? onSubmitted;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final field = Container(
      height: 52,
      decoration: BoxDecoration(
        color: colors.surfaceContainer,
        borderRadius: BorderRadius.circular(Dino.pill),
        border: Border.all(color: colors.outlineVariant, width: 1.6),
        boxShadow: dark
            ? null
            : [
                BoxShadow(
                  color: Dino.ink.withValues(alpha: 0.06),
                  offset: const Offset(0, 3),
                  blurRadius: 0,
                ),
              ],
      ),
      child: Row(
        children: [
          const SizedBox(width: 8),
          Container(
            width: 36,
            height: 36,
            decoration: const BoxDecoration(
              color: Dino.mintPale,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.search_rounded,
              size: 19,
              color: Dino.mintDark,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: controller == null
                ? InkWell(
                    onTap: onTap,
                    borderRadius: BorderRadius.circular(Dino.pill),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        hint,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ),
                  )
                : TextField(
                    controller: controller,
                    onSubmitted: onSubmitted,
                    textInputAction: TextInputAction.search,
                    style: Theme.of(context).textTheme.bodyMedium,
                    decoration: InputDecoration(
                      isDense: true,
                      filled: false,
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      hintText: hint,
                      contentPadding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
          ),
          ?trailing,
          const SizedBox(width: 6),
        ],
      ),
    );
    return field;
  }
}

class DinoDotPattern extends StatelessWidget {
  const DinoDotPattern({super.key, required this.child, this.opacity = 0.05});
  final Widget child;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return RepaintBoundary(
      child: CustomPaint(
        painter: _DotPainter(
          color: (dark ? Colors.white : Dino.ink).withValues(alpha: opacity),
        ),
        child: child,
      ),
    );
  }
}

class _DotPainter extends CustomPainter {
  _DotPainter({required this.color});
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    const step = 28.0;
    for (var y = 14.0; y < size.height; y += step) {
      for (var x = 14.0; x < size.width; x += step) {
        canvas.drawCircle(Offset(x, y), 1.4, paint);
      }
    }
  }

  @override
  bool shouldRepaint(_DotPainter oldDelegate) => oldDelegate.color != color;
}
