import 'package:go_router/go_router.dart';
import '../../features/breathing/domain/entities/breathing_method.dart';
import '../../features/breathing/presentation/pages/home_page.dart';
import '../../features/breathing/presentation/pages/method_detail_page.dart';
import '../../features/breathing/presentation/pages/session_page.dart';
import '../../features/breathing/presentation/pages/session_summary_page.dart';

/// Typed payload passed from the detail page into the session route.
typedef SessionLaunchArgs = ({BreathingMethod method, int rounds});

/// Typed payload passed from the session route into the summary route.
typedef SessionSummaryArgs = ({
  String methodName,
  int elapsedSeconds,
  int rounds,
});

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => const HomePage()),
    GoRoute(
      path: '/methods/:id',
      builder: (context, state) =>
          MethodDetailPage(methodId: state.pathParameters['id']!),
    ),
    GoRoute(
      path: '/methods/:id/session',
      builder: (context, state) {
        final args = state.extra as SessionLaunchArgs;
        return SessionPage(method: args.method, rounds: args.rounds);
      },
    ),
    GoRoute(
      path: '/summary',
      builder: (context, state) {
        final args = state.extra as SessionSummaryArgs;
        return SessionSummaryPage(
          methodName: args.methodName,
          elapsedSeconds: args.elapsedSeconds,
          rounds: args.rounds,
        );
      },
    ),
  ],
);
