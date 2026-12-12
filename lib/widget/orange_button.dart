
import 'package:flutter/material.dart';

class OrangeButton extends StatelessWidget {
  const OrangeButton({
    super.key,
    required this.onPressed,
    required this.label,
    this.icon,
    this.trailing,
    this.height = 54,
    this.trailingAtEdge = false
  });

  final VoidCallback onPressed;
  final String label;
  final Widget? icon, trailing;
  final double height;
  final bool trailingAtEdge;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFFF9700), Color(0xFFFF5900)
            ]
        ),
        borderRadius: BorderRadius.circular(32),
        boxShadow: const [
          BoxShadow( color: Color(0x2EFF6A00) , blurRadius: 10, offset: Offset(2, 4))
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
                padding: const EdgeInsets.symmetric( horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if ( icon != null ) ...[ icon!, const SizedBox(width: 10,)],
                    if ( trailingAtEdge ) const Spacer(),
                    Text(
                      label,
                      style: const TextStyle( color:  Colors.white , fontSize: 16 , fontWeight: FontWeight.w700),
                    ),
                    if ( trailingAtEdge ) const Spacer(),
                    if ( trailing != null ) ...[ const SizedBox(width: 10,), trailing!],
                  ],
                ),
            ),
          ),
        ),
      ),
    );
  }
}
