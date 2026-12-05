import 'package:flutter/material.dart';
import '../core/app_assets.dart';
import '../core/app_theme.dart';

class SavorIcon extends StatelessWidget {
  const SavorIcon(
    this.name, {
    super.key,
    this.active = false,
    this.size = 24,
    this.color,
  });
  final String name;
  final bool active;
  final double size;
  final Color? color;
  @override
  Widget build(BuildContext context) => Image.asset(
    AppAssets.icon(name, active: active),
    width: size,
    height: size,
    color: color,
    filterQuality: FilterQuality.high,
  );
}

class OrangeButton extends StatelessWidget {
  const OrangeButton({
    super.key,
    required this.onPressed,
    required this.label,
    this.icon,
    this.trailing,
    this.height = 54,
    this.trailingAtEdge = false,
  });
  final VoidCallback onPressed;
  final String label;
  final Widget? icon, trailing;
  final double height;
  final bool trailingAtEdge;
  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      gradient: AppColors.gradient,
      borderRadius: BorderRadius.circular(32),
      border: Border.all(color: Colors.white.withValues(alpha: .5)),
      boxShadow: const [
        BoxShadow(
          color: Color(0x2EFF6A00),
          blurRadius: 10,
          offset: Offset(0, 4),
        ),
      ],
    ),
    child: Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(32),
      child: InkWell(
        borderRadius: BorderRadius.circular(32),
        onTap: onPressed,
        child: SizedBox(
          height: height,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) ...[icon!, const SizedBox(width: 10)],
                if (trailingAtEdge) const Spacer(),
                Text(
                  label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (trailingAtEdge) const Spacer(),
                if (trailing != null) ...[const SizedBox(width: 12), trailing!],
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

class RoundButton extends StatelessWidget {
  const RoundButton({
    super.key,
    required this.child,
    required this.onPressed,
    required this.tooltip,
    this.orange = false,
    this.size = 42,
  });
  final Widget child;
  final VoidCallback onPressed;
  final String tooltip;
  final bool orange;
  final double size;
  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: orange ? null : AppColors.surface.withValues(alpha: .94),
      gradient: orange ? AppColors.gradient : null,
      boxShadow: AppColors.shadow,
    ),
    child: IconButton(
      padding: EdgeInsets.zero,
      tooltip: tooltip,
      onPressed: onPressed,
      color: orange ? Colors.white : AppColors.ink,
      icon: child,
    ),
  );
}

class SectionHeading extends StatelessWidget {
  const SectionHeading(this.title, {super.key, this.action, this.onAction});
  final String title;
  final String? action;
  final VoidCallback? onAction;
  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(
        child: Text(title, style: Theme.of(context).textTheme.titleMedium),
      ),
      if (action != null)
        TextButton(
          onPressed: onAction,
          style: TextButton.styleFrom(
            padding: const EdgeInsets.only(left: 12),
            minimumSize: const Size(0, 36),
          ),
          child: Text(action!, style: const TextStyle(fontSize: 13)),
        ),
    ],
  );
}

class RatingLabel extends StatelessWidget {
  const RatingLabel(this.rating, {super.key, this.size = 13});
  final double rating, size;
  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(Icons.star_rounded, color: AppColors.amber, size: size + 4),
      const SizedBox(width: 2),
      Text(
        rating.toStringAsFixed(1),
        style: TextStyle(
          fontSize: size,
          color: AppColors.orange,
          fontWeight: FontWeight.w600,
        ),
      ),
    ],
  );
}

class PageDots extends StatelessWidget {
  const PageDots({super.key, required this.count, required this.current});
  final int count, current;
  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: List.generate(
      count,
      (index) => AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        margin: const EdgeInsets.symmetric(horizontal: 3),
        width: index == current ? 12 : 9,
        height: 9,
        decoration: BoxDecoration(
          color: index == current ? AppColors.orange : const Color(0xFFD4C9C2),
          borderRadius: BorderRadius.circular(6),
        ),
      ),
    ),
  );
}
