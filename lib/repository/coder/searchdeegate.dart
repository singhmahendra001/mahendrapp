import 'package:flutter/material.dart';

class _SearchBarDelegate extends SliverPersistentHeaderDelegate {
  final Widget child;

  _SearchBarDelegate({required this.child});

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: Colors.grey[100], // ✅ BACKGROUND COLOR FOR PINNED STATE
      child: child,
    );
  }

  @override
  double get maxExtent => 70; // ✅ SEARCH BAR HEIGHT

  @override
  double get minExtent => 70; // ✅ SEARCH BAR HEIGHT

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) {
    return false;
  }
}