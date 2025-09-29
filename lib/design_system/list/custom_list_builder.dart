import 'package:flutter/material.dart';

class CustomListView<T> extends StatelessWidget {
  const CustomListView({
    super.key,
    required this.items,
    required this.itemBuilder,
    this.emptyBuilder,
    this.physics = const AlwaysScrollableScrollPhysics(),
    this.padding = const EdgeInsets.all(0),
    this.onItemTap,
  });

  final List<T> items;
  final Widget Function(BuildContext context, T item, int index) itemBuilder;
  final Widget Function(BuildContext context)? emptyBuilder;
  final ScrollPhysics physics;
  final EdgeInsetsGeometry padding;
  final void Function(T item, int index)? onItemTap;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return ListView(
        physics: physics,
        padding: padding,
        children: [emptyBuilder?.call(context) ?? const _DefaultEmpty()],
      );
    }

    return ListView.builder(
      physics: physics,
      padding: padding,
      itemCount: items.length,
      itemBuilder: (ctx, i) {
        final child = itemBuilder(ctx, items[i], i);
        if (onItemTap != null) {
          return InkWell(onTap: () => onItemTap!(items[i], i), child: child);
        }
        return child;
      },
    );
  }
}

class _DefaultEmpty extends StatelessWidget {
  const _DefaultEmpty();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 240,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(Icons.inbox_outlined, size: 40, color: Colors.grey),
            SizedBox(height: 8),
            Text('No items available', style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}
