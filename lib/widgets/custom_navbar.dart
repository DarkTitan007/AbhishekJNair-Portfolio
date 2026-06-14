import 'dart:ui';

import 'package:flutter/material.dart';

class CustomNavbar extends StatelessWidget {
  final Function(String) onNavItemTap;

  const CustomNavbar({
    super.key,
    required this.onNavItemTap,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 20,
      left: 40,
      right: 40,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: 20,
            sigmaY: 20,
          ),
          child: Container(
            height: 75,
            padding: const EdgeInsets.symmetric(
              horizontal: 30,
            ),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(.05),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: Colors.white12,
              ),
            ),
            child: Row(
              children: [
                const Text(
                  "AN",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 26,
                  ),
                ),
                const Spacer(),
                NavItem(title: "About", onTap: () => onNavItemTap("About")),
                NavItem(title: "Experience", onTap: () => onNavItemTap("Experience")),
                NavItem(title: "Projects", onTap: () => onNavItemTap("Projects")),
                NavItem(title: "Skills", onTap: () => onNavItemTap("Skills")),
                NavItem(title: "Contact", onTap: () => onNavItemTap("Contact")),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class NavItem extends StatefulWidget {
  final String title;
  final VoidCallback onTap;

  const NavItem({
    super.key,
    required this.title,
    required this.onTap,
  });

  @override
  State<NavItem> createState() => _NavItemState();
}

class _NavItemState extends State<NavItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        behavior: HitTestBehavior.opaque,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 15,
            vertical: 8,
          ),
          child: AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 200),
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 16,
              color: _isHovered ? const Color(0xff00E5FF) : Colors.white,
            ),
            child: Text(widget.title),
          ),
        ),
      ),
    );
  }
}