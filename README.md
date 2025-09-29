# 📈 Portfolio Trading Flutter App

A simplified **trading portfolio monitoring** application for Flutter.  
This app displays the user's investment portfolio with **real-time price updates**, showcasing balance and individual positions with detailed metrics.

---

## 🚀 Features

- ✅ Display **portfolio balance**: net value, profit & loss (PnL), and PnL percentage.  
- ✅ Show detailed **position data**: ticker, company name, quantity, price, cost, market value, and live PnL.  
- ✅ **Live price simulation** every second to mimic open market behavior.  
- ✅ **Reactive UI updates** using **Cubit + Flutter Bloc**.  
- ✅ Clean, **programmatic UI** with reusable widgets.  
- ✅ Comprehensive **error handling** with `DataState`.  
- ✅ Architecture following **Clean Architecture** with **Use Cases & Repositories**.

---

## 🧱 Architecture Overview

The project follows **Clean Architecture**, separating concerns into distinct layers.

---

### 📦 Data Layer
- Handles fetching and decoding raw data from the API.  
- Implements repositories:  
  - `PortfolioRepositoryImpl`  
  - `LivePricesRepositoryImpl`  
- Defines API endpoints and network configuration with **Dio**.  
- Returns results wrapped in `DataState` (`DataSuccess`, `DataFailure`).  

---

### 🧠 Domain Layer
- Defines **business rules** and **use cases**.  
- Pure Dart models (no Flutter imports).  
- Defines abstract repositories:  
  - `PortfolioRepository`  
  - `LivePricesRepository`  

#### Use Cases:
- `FetchPortfolioUseCase` → fetches portfolio once.  
- `StartLivePricesUseCase` → starts live price updates stream.  
- `StopLivePricesUseCase` → stops live price updates.  

---

### 🎨 Presentation Layer
- Handles UI and state management.  
- Uses **Cubit (Flutter Bloc)** for reactive updates.  

#### Cubit:
- `PortfolioCubit`:
  - Loads portfolio data.  
  - Maps data into `PortfolioHeaderModel` for UI.  
  - Subscribes to **live prices** stream and updates positions in real time.  
  - Toggles language with state persistence.  
  - Stops live updates on `close()`.

#### Widgets:
- `PortfolioPage` → entry screen with Bloc integration.  
- `BarakaCustomAppBar` → displays Net Value, PnL, language toggle.  
- `PortfolioMobileBuilder` → renders portfolio positions.  
- `PositionRow` → reusable row showing ticker, price, and PnL.  
- `CustomLoadingIndicator` → loading state indicator.  

---

## 🔄 Live Price Simulation

A background service simulates **live prices** for each instrument, updating every second.

### Mechanics:
- Each `lastTradedPrice` fluctuates within a **±10% range**.  
- Updated fields per tick:
  - `marketValue = quantity * lastTradedPrice`  
  - `pnl = marketValue - cost`  
  - `pnlPercentage = (pnl * 100) / cost`  

### Aggregated Balance:
- `netValue = sum of all marketValues`  
- `pnl = sum of all pnls`  
- `pnlPercentage = (pnl * 100) / total cost`  

These updates are emitted via **stream** and reflected live in the UI.

---

## 🛠 Dependency Injection (DI)

This project uses **[GetIt](https://pub.dev/packages/get_it)** as the service locator for **dependency injection**, ensuring loose coupling and testability across layers.

### ⚡ Initialization Flow

At app startup (`main.dart`):

```dart
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  injector.configurePreLoginRequisites(
    completion: () async {
      runApp(const BarakaRoot());
    },
  );
}

GetIt locator = GetIt.instance;
```

The `configurePreLoginRequisites` method is invoked before the app runs:

```dart
Future<void> configurePreLoginRequisites({
  required Function() completion,
}) async {
  network.setup();
  endpoint.setup();
  repository.setup();
  cubit.setup();
  completion();
}
```

### ✅ What DI Handles

The DI container (`GetIt`) **centralizes the creation and registration of dependencies**:

- **Network**  
  - Configures and registers `Dio` clients with base URL, timeouts, and interceptors.

- **Endpoints**  
  - Registers Retrofit API service classes (e.g., `PortfolioEndPoint`).

- **Repositories**  
  - Implements domain contracts and data source bindings (`PortfolioRepositoryImpl`, `LivePricesRepositoryImpl`).

- **Cubits**  
  - Registers state managers such as `PortfolioCubit`.  
  - `PortfolioCubit` is injected with three use cases:
    - `FetchPortfolioUseCase` → fetches portfolio data.  
    - `StartLivePricesUseCase` → starts live price streaming.  
    - `StopLivePricesUseCase` → stops live price streaming.

### Benefits

- **Centralized Control** – All dependencies are configured in one place.  
- **Testability** – Any dependency can be mocked and swapped in tests.  
- **Loose Coupling** – Classes depend on abstractions (`Repository`, `UseCase`) instead of concrete implementations.  
- **Scalability** – Easy to extend with new features by just registering new dependencies.  

---

## 🧪 Testing

The project uses **`flutter_test`**, **`mocktail`**, and **`bloc_test`** for unit testing.

- `PortfolioCubit` is fully unit-tested with mocked use cases.  
- Covered scenarios:
  - ✅ Emits `[PortfolioLoading, PortfolioLoaded]` when fetch succeeds.  
  - ✅ Emits `[PortfolioLoading, PortfolioError]` when fetch fails.  
  - ✅ Emits updated state when `toggleLanguage` is called.  
  - ✅ Subscribes/unsubscribes to **live prices stream** correctly.  
  - ✅ Calls `StopLivePricesUseCase` on `close()`.  

### Example:

```dart
blocTest<PortfolioCubit, PortfolioState>(
  'emits [PortfolioLoading, PortfolioLoaded] when fetch is success',
  build: () {
    when(() => mockFetch.call(any()))
        .thenAnswer((_) async => DataSuccess(fakeResponse));
    when(() => mockStartLive.call(any()))
        .thenAnswer((_) async => const Stream.empty());
    return cubit;
  },
  act: (cubit) => cubit.loadPortfolio(),
  expect: () => [
    isA<PortfolioLoading>(),
    isA<PortfolioLoaded>(),
  ],
  verify: (_) {
    verify(() => mockFetch.call(any())).called(1);
    verify(() => mockStartLive.call(any())).called(1);
  },
);
```

---

## 📦 Dependencies

dependencies:
  bloc_test: ^10.0.0
  dio: ^5.9.0
  dio_clean_http_response: ^2.0.0
  equatable: ^2.0.7
  flutter_bloc: ^9.1.1
  get_it: ^8.2.0
  json_annotation: ^4.9.0
  mocktail: ^1.0.4
  retrofit: ^4.7.2
  build_runner: ^2.7.1
  retrofit_generator: ^10.0.5

---

## 📝 Example Flow

1. `main.dart` takes care of setting up **dependency injection** before the app starts.  
2. After DI setup, the app runs `BarakaRoot`, which sets up `MaterialApp`.  
3. User opens `PortfolioPage`.  
4. `PortfolioCubit` loads data → emits `PortfolioLoading`.  
5. Repository fetches portfolio → returns `DataSuccess`.  
6. Cubit emits `PortfolioLoaded` with header + positions.  
7. `StartLivePricesUseCase` begins stream → UI updates every second.  
8. User toggles language → `isArabic` flips in state.  
9. When page closes → `StopLivePricesUseCase` stops the stream.  

---

## 🎯 Benefits

| Feature            | Benefit                                                               |
| ------------------ | --------------------------------------------------------------------- |
| 🔄 Loosely Coupled | Clean separation of layers via Use Cases + Repositories               |
| 🧪 Testable        | Mock use cases and repositories with `bloc_test` + `mocktail`         |
| 📦 Scalable        | Easily extend to new endpoints (new repo + use case)                  |
| ♻️ Maintainable    | Centralized data models & state handling                              |
| ⚡ Reactive        | Real-time updates via **stream + Cubit**                              |

---

## 🚀 Getting Started

```bash
# Get dependencies
flutter clean && flutter pub get

# Run app
flutter run

# Run tests
flutter test
```

---

👨‍💻 Built with **Flutter + Clean Architecture + Bloc**  
📊 Real-time trading simulation with test-driven reliability.