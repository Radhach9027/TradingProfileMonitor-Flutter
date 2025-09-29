import 'package:baraka_mobile_assignment/features/portfolio/data/models/portfolio_response.dart';
import 'package:baraka_mobile_assignment/features/portfolio/domain/models/portfolio_header_model.dart';
import 'package:equatable/equatable.dart';

abstract class PortfolioState extends Equatable {
  const PortfolioState();

  @override
  List<Object?> get props => [];
}

class PortfolioInitial extends PortfolioState {}

class PortfolioLoading extends PortfolioState {}

class PortfolioLoaded extends PortfolioState {
  final PortfolioResponse portfolio;
  final PortfolioHeaderModel headerModel;
  final bool isArabic;

  const PortfolioLoaded({
    required this.portfolio,
    required this.headerModel,
    this.isArabic = false,
  });

  PortfolioLoaded copyWith({
    PortfolioResponse? portfolio,
    PortfolioHeaderModel? headerModel,
    bool? isArabic,
  }) {
    return PortfolioLoaded(
      portfolio: portfolio ?? this.portfolio,
      headerModel: headerModel ?? this.headerModel,
      isArabic: isArabic ?? this.isArabic,
    );
  }

  @override
  List<Object?> get props => [portfolio, headerModel, isArabic];
}

class PortfolioError extends PortfolioState {
  final String message;

  const PortfolioError(this.message);

  @override
  List<Object?> get props => [message];
}
