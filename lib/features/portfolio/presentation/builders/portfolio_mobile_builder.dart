import 'package:baraka_mobile_assignment/design_system/list/custom_list_builder.dart';
import 'package:baraka_mobile_assignment/features/portfolio/data/models/portfolio_response.dart';
import 'package:baraka_mobile_assignment/features/portfolio/presentation/widgets/portfolio_row_widget.dart';
import 'package:flutter/widgets.dart';

class PortfolioMobileBuilder extends StatelessWidget {
  const PortfolioMobileBuilder({
    super.key,
    required this.positions,
    this.onItemTap,
  });

  final List<Position> positions;
  final void Function(Position item, int index)? onItemTap;

  @override
  Widget build(BuildContext context) {
    return CustomListView<Position>(
      items: positions,
      emptyBuilder: (_) => const Center(child: Text('No positions available')),
      itemBuilder: (_, position, index) => PositionRow(position: position),
      onItemTap: onItemTap,
    );
  }
}
