import 'dart:async';
import 'package:baraka_mobile_assignment/core/data_state.dart';
import 'package:baraka_mobile_assignment/core/use_case.dart';
import 'package:baraka_mobile_assignment/features/portfolio/data/models/portfolio_response.dart';
import 'package:baraka_mobile_assignment/features/portfolio/domain/usecases/fetch_portfolio_use_case.dart';
import 'package:baraka_mobile_assignment/features/portfolio/domain/usecases/start_live_prices_use_case.dart';
import 'package:baraka_mobile_assignment/features/portfolio/domain/usecases/stop_live_prices_use_case.dart';
import 'package:baraka_mobile_assignment/features/portfolio/presentation/cubit/portfolio_cubit.dart';
import 'package:baraka_mobile_assignment/features/portfolio/presentation/cubit/portfolio_state.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockFetchPortfolioUseCase extends Mock implements FetchPortfolioUseCase {}

class MockStartLivePricesUseCase extends Mock
    implements StartLivePricesUseCase {}

class MockStopLivePricesUseCase extends Mock implements StopLivePricesUseCase {}

void main() {
  late PortfolioCubit cubit;
  late MockFetchPortfolioUseCase mockFetch;
  late MockStartLivePricesUseCase mockStartLive;
  late MockStopLivePricesUseCase mockStopLive;

  final fakeInstrument = Instrument(
    ticker: 'GOOG',
    name: 'Alphabet Inc.',
    exchange: 'NASDAQ',
    currency: 'USD',
    lastTradedPrice: 100,
  );

  final fakeResponse = PortfolioResponse(
    portfolio: Portfolio(
      balance: Balance(netValue: 200, pnl: 50, pnlPercentage: 25),
      positions: [
        Position(
          instrument: fakeInstrument,
          quantity: 1,
          averagePrice: 150,
          cost: 150,
          marketValue: 200,
          pnl: 50,
          pnlPercentage: 25,
        ),
      ],
    ),
  );

  setUpAll(() {
    registerFallbackValue(const NoParams());
    registerFallbackValue(<Position>[]);
  });

  setUp(() {
    mockFetch = MockFetchPortfolioUseCase();
    mockStartLive = MockStartLivePricesUseCase();
    mockStopLive = MockStopLivePricesUseCase();
    cubit = PortfolioCubit(mockFetch, mockStartLive, mockStopLive);
  });

  tearDown(() async {
    await cubit.close();
  });

  group('PortfolioCubit', () {
    blocTest<PortfolioCubit, PortfolioState>(
      'emits [PortfolioLoading, PortfolioLoaded] when fetch is success',
      build: () {
        when(
          () => mockFetch.call(any<NoParams>()),
        ).thenAnswer((_) async => DataSuccess(fakeResponse));

        when(
          () => mockStartLive.call(any<List<Position>>()),
        ).thenAnswer((_) async => const Stream.empty());
        when(() => mockStopLive.call()).thenAnswer((_) async {});

        return cubit;
      },
      act: (c) => c.loadPortfolio(),
      expect: () => [
        isA<PortfolioLoading>(),
        isA<PortfolioLoaded>()
            .having((s) => s.portfolio, 'portfolio', fakeResponse)
            .having((s) => s.headerModel.netValueDisplay, 'netValue', '200.00')
            .having((s) => s.headerModel.pnlDisplay, 'pnl', '+50.00')
            .having((s) => s.headerModel.pnlPercentDisplay, 'pnl%', '+25.00%'),
      ],
      verify: (_) {
        verify(() => mockFetch.call(any<NoParams>())).called(1);
        verify(() => mockStartLive.call(any<List<Position>>())).called(1);
        verify(
          () => mockStopLive.call(),
        ).called(1); // optional but good to assert
      },
    );

    blocTest<PortfolioCubit, PortfolioState>(
      'emits [PortfolioLoading, PortfolioError] when fetch fails',
      build: () {
        when(
          () => mockFetch.call(any<NoParams>()),
        ).thenAnswer((_) async => const DataFailure("Server error"));
        when(() => mockStopLive.call()).thenAnswer((_) async {});
        return cubit;
      },
      act: (c) => c.loadPortfolio(),
      expect: () => [
        isA<PortfolioLoading>(),
        isA<PortfolioError>().having(
          (s) => s.message,
          'message',
          "Server error",
        ),
      ],
    );

    blocTest<PortfolioCubit, PortfolioState>(
      'emits updated state when toggleLanguage is called',
      build: () {
        when(
          () => mockFetch.call(any<NoParams>()),
        ).thenAnswer((_) async => DataSuccess(fakeResponse));
        when(
          () => mockStartLive.call(any<List<Position>>()),
        ).thenAnswer((_) async => const Stream.empty());
        when(() => mockStopLive.call()).thenAnswer((_) async {});
        return cubit;
      },
      act: (c) async {
        await c.loadPortfolio();
        c.toggleLanguage();
      },
      expect: () => [
        isA<PortfolioLoading>(),
        isA<PortfolioLoaded>().having((s) => s.isArabic, 'isArabic', false),
        isA<PortfolioLoaded>().having((s) => s.isArabic, 'isArabic', true),
      ],
    );

    test('calls StopLivePricesUseCase when cubit is closed', () async {
      when(() => mockStopLive.call()).thenAnswer((_) async {});
      await cubit.close();
      verify(() => mockStopLive.call()).called(1);
    });
  });
}
