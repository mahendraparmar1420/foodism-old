import 'package:flutter/material.dart';

class SearchInkWellOverlay extends StatelessWidget {
  const SearchInkWellOverlay({
    super.key,
    this.openContainer,
    this.height,
    this.child,
  });

  final VoidCallback? openContainer;
  final double? height;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      child: InkWell(
        onTap: openContainer,
        child: child,
      ),
    );
  }
}

