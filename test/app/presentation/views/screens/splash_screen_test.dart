// test/app/presentation/views/splash_screen_test.dart

import 'dart:async';

import 'package:chat_app/app/presentation/view_model/app_events.dart';
import 'package:chat_app/app/presentation/view_model/app_states.dart';
import 'package:chat_app/app/presentation/view_model/app_view_model.dart';
import 'package:chat_app/app/presentation/views/screens/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:chat_app/core/routes/app_routes.dart';

@GenerateMocks([AppViewModel])
import 'splash_screen_test.mocks.dart';

void main() {
  late MockAppViewModel mockAppViewModel;
  late StreamController<AppStates> streamController;
  late GetIt getIt;
  late GlobalKey<NavigatorState> navKey;

  setUp(() {
    streamController = StreamController<AppStates>.broadcast();
    mockAppViewModel = MockAppViewModel();
    navKey = GlobalKey<NavigatorState>();
    getIt = GetIt.instance;

    if (getIt.isRegistered<AppViewModel>()) {
      getIt.unregister<AppViewModel>();
    }
    getIt.registerSingleton<AppViewModel>(mockAppViewModel);

    when(mockAppViewModel.stream).thenAnswer((_) => streamController.stream);
    when(mockAppViewModel.state).thenReturn(const AppStates());
    when(mockAppViewModel.doIntent(any)).thenReturn(null);
  });

  tearDown(() async {
    await streamController.close();
    if (getIt.isRegistered<AppViewModel>()) {
      getIt.unregister<AppViewModel>();
    }
  });

  Widget buildTestableWidget() {
    return MaterialApp(
      navigatorKey: navKey,
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case AppRoutes.home:
            return MaterialPageRoute(
              builder: (_) => const Scaffold(body: Text('Home Screen')),
            );
          case AppRoutes.login:
            return MaterialPageRoute(
              builder: (_) => const Scaffold(body: Text('Login Screen')),
            );
          default:
            return MaterialPageRoute(builder: (_) => const SplashScreen());
        }
      },
      initialRoute: '/',
    );
  }

  group('SplashScreen', () {
    testWidgets('dispatches CheckAuthEvent on init', (tester) async {
      await tester.pumpWidget(buildTestableWidget());
      await tester.pump();

      verify(
        mockAppViewModel.doIntent(argThat(isA<CheckAuthEvent>())),
      ).called(1);
    });

    testWidgets('shows CircularProgressIndicator while checking',
        (tester) async {
      await tester.pumpWidget(buildTestableWidget());
      await tester.pump();

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('navigates to home when status is authenticated',
        (tester) async {
      await tester.pumpWidget(buildTestableWidget());
      await tester.pump();  // let initState run

      // emit authenticated state
      streamController.add(const AppStates(status: AppStatus.authenticated));
      await tester.pump();          // deliver stream event
      await tester.pumpAndSettle(); // finish the route transition

      expect(find.text('Home Screen'), findsOneWidget);
    });

    testWidgets('navigates to login when status is unauthenticated',
        (tester) async {
      await tester.pumpWidget(buildTestableWidget());
      await tester.pump();

      streamController.add(const AppStates(status: AppStatus.unauthenticated));
      await tester.pump();
      await tester.pumpAndSettle();

      expect(find.text('Login Screen'), findsOneWidget);
    });
  });
}