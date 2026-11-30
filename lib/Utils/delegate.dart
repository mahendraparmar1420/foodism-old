import 'package:flutter/material.dart';

class Delegate extends SliverPersistentHeaderDelegate {
  final List<Widget> list;
  // TabController tabController;

  Delegate(this.list,);

  @override
  Widget build(BuildContext context, double shrinkOffset,
      bool overlapsContent) {
    return TabBar(tabs: list);
  }

  @override
  double get maxExtent => 150;

  @override
  double get minExtent => 60;

  @override
  bool shouldRebuild(SliverPersistentHeaderDelegate oldDelegate) {
    return true;
  }
}