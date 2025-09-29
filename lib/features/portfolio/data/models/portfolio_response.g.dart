// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'portfolio_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PortfolioResponse _$PortfolioResponseFromJson(Map<String, dynamic> json) =>
    PortfolioResponse(
      portfolio: Portfolio.fromJson(json['portfolio'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PortfolioResponseToJson(PortfolioResponse instance) =>
    <String, dynamic>{'portfolio': instance.portfolio.toJson()};

Portfolio _$PortfolioFromJson(Map<String, dynamic> json) => Portfolio(
  balance: Balance.fromJson(json['balance'] as Map<String, dynamic>),
  positions: (json['positions'] as List<dynamic>)
      .map((e) => Position.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$PortfolioToJson(Portfolio instance) => <String, dynamic>{
  'balance': instance.balance.toJson(),
  'positions': instance.positions.map((e) => e.toJson()).toList(),
};

Balance _$BalanceFromJson(Map<String, dynamic> json) => Balance(
  netValue: (json['netValue'] as num).toDouble(),
  pnl: (json['pnl'] as num).toDouble(),
  pnlPercentage: (json['pnlPercentage'] as num).toDouble(),
);

Map<String, dynamic> _$BalanceToJson(Balance instance) => <String, dynamic>{
  'netValue': instance.netValue,
  'pnl': instance.pnl,
  'pnlPercentage': instance.pnlPercentage,
};

Position _$PositionFromJson(Map<String, dynamic> json) => Position(
  instrument: Instrument.fromJson(json['instrument'] as Map<String, dynamic>),
  quantity: (json['quantity'] as num).toDouble(),
  averagePrice: (json['averagePrice'] as num).toDouble(),
  cost: (json['cost'] as num).toDouble(),
  marketValue: (json['marketValue'] as num).toDouble(),
  pnl: (json['pnl'] as num).toDouble(),
  pnlPercentage: (json['pnlPercentage'] as num).toDouble(),
);

Map<String, dynamic> _$PositionToJson(Position instance) => <String, dynamic>{
  'instrument': instance.instrument.toJson(),
  'quantity': instance.quantity,
  'averagePrice': instance.averagePrice,
  'cost': instance.cost,
  'marketValue': instance.marketValue,
  'pnl': instance.pnl,
  'pnlPercentage': instance.pnlPercentage,
};

Instrument _$InstrumentFromJson(Map<String, dynamic> json) => Instrument(
  ticker: json['ticker'] as String,
  name: json['name'] as String,
  exchange: json['exchange'] as String,
  currency: json['currency'] as String,
  lastTradedPrice: (json['lastTradedPrice'] as num).toDouble(),
);

Map<String, dynamic> _$InstrumentToJson(Instrument instance) =>
    <String, dynamic>{
      'ticker': instance.ticker,
      'name': instance.name,
      'exchange': instance.exchange,
      'currency': instance.currency,
      'lastTradedPrice': instance.lastTradedPrice,
    };
