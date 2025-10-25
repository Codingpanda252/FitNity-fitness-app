import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:page_transition/page_transition.dart';
import 'package:provider/provider.dart';
import '/backend/backend.dart';

import '/auth/base_auth_user_provider.dart';

import '/main.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/lat_lng.dart';
import '/flutter_flow/place.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'serialization_util.dart';

import '/index.dart';

export 'package:go_router/go_router.dart';
export 'serialization_util.dart';

const kTransitionInfoKey = '__transition_info__';

GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

class AppStateNotifier extends ChangeNotifier {
  AppStateNotifier._();

  static AppStateNotifier? _instance;
  static AppStateNotifier get instance => _instance ??= AppStateNotifier._();

  BaseAuthUser? initialUser;
  BaseAuthUser? user;
  bool showSplashImage = true;
  String? _redirectLocation;

  /// Determines whether the app will refresh and build again when a sign
  /// in or sign out happens. This is useful when the app is launched or
  /// on an unexpected logout. However, this must be turned off when we
  /// intend to sign in/out and then navigate or perform any actions after.
  /// Otherwise, this will trigger a refresh and interrupt the action(s).
  bool notifyOnAuthChange = true;

  bool get loading => user == null || showSplashImage;
  bool get loggedIn => user?.loggedIn ?? false;
  bool get initiallyLoggedIn => initialUser?.loggedIn ?? false;
  bool get shouldRedirect => loggedIn && _redirectLocation != null;

  String getRedirectLocation() => _redirectLocation!;
  bool hasRedirect() => _redirectLocation != null;
  void setRedirectLocationIfUnset(String loc) => _redirectLocation ??= loc;
  void clearRedirectLocation() => _redirectLocation = null;

  /// Mark as not needing to notify on a sign in / out when we intend
  /// to perform subsequent actions (such as navigation) afterwards.
  void updateNotifyOnAuthChange(bool notify) => notifyOnAuthChange = notify;

  void update(BaseAuthUser newUser) {
    final shouldUpdate =
        user?.uid == null || newUser.uid == null || user?.uid != newUser.uid;
    initialUser ??= newUser;
    user = newUser;
    // Refresh the app on auth change unless explicitly marked otherwise.
    // No need to update unless the user has changed.
    if (notifyOnAuthChange && shouldUpdate) {
      notifyListeners();
    }
    // Once again mark the notifier as needing to update on auth change
    // (in order to catch sign in / out events).
    updateNotifyOnAuthChange(true);
  }

  void stopShowingSplashImage() {
    showSplashImage = false;
    notifyListeners();
  }
}

GoRouter createRouter(AppStateNotifier appStateNotifier) => GoRouter(
      initialLocation: '/',
      debugLogDiagnostics: true,
      refreshListenable: appStateNotifier,
      navigatorKey: appNavigatorKey,
      errorBuilder: (context, state) =>
          appStateNotifier.loggedIn ? DashboardWidget() : LandingPageWidget(),
      routes: [
        FFRoute(
          name: '_initialize',
          path: '/',
          builder: (context, _) => appStateNotifier.loggedIn
              ? DashboardWidget()
              : LandingPageWidget(),
        ),
        FFRoute(
          name: LandingPageWidget.routeName,
          path: LandingPageWidget.routePath,
          builder: (context, params) => LandingPageWidget(),
        ),
        FFRoute(
          name: LoginPageWidget.routeName,
          path: LoginPageWidget.routePath,
          builder: (context, params) => LoginPageWidget(),
        ),
        FFRoute(
          name: SignupPageWidget.routeName,
          path: SignupPageWidget.routePath,
          builder: (context, params) => SignupPageWidget(),
        ),
        FFRoute(
          name: DashboardWidget.routeName,
          path: DashboardWidget.routePath,
          builder: (context, params) => DashboardWidget(),
        ),
        FFRoute(
          name: MoodTrackerWidget.routeName,
          path: MoodTrackerWidget.routePath,
          builder: (context, params) => MoodTrackerWidget(),
        ),
        FFRoute(
          name: SecretDiaryWidget.routeName,
          path: SecretDiaryWidget.routePath,
          builder: (context, params) => SecretDiaryWidget(),
        ),
        FFRoute(
          name: Affirmations2Widget.routeName,
          path: Affirmations2Widget.routePath,
          builder: (context, params) => Affirmations2Widget(),
        ),
        FFRoute(
          name: DailyReflectionWidget.routeName,
          path: DailyReflectionWidget.routePath,
          builder: (context, params) => DailyReflectionWidget(),
        ),
        FFRoute(
          name: GratitudeJarWidget.routeName,
          path: GratitudeJarWidget.routePath,
          builder: (context, params) => GratitudeJarWidget(),
        ),
        FFRoute(
          name: MeditationWidget.routeName,
          path: MeditationWidget.routePath,
          builder: (context, params) => MeditationWidget(),
        ),
        FFRoute(
          name: BreathingExerciseWidget.routeName,
          path: BreathingExerciseWidget.routePath,
          builder: (context, params) => BreathingExerciseWidget(),
        ),
        FFRoute(
          name: WorryBoxWidget.routeName,
          path: WorryBoxWidget.routePath,
          builder: (context, params) => WorryBoxWidget(),
        ),
        FFRoute(
          name: TreasureBoxWidget.routeName,
          path: TreasureBoxWidget.routePath,
          builder: (context, params) => TreasureBoxWidget(),
        ),
        FFRoute(
          name: PanicHelpWidget.routeName,
          path: PanicHelpWidget.routePath,
          builder: (context, params) => PanicHelpWidget(),
        ),
        FFRoute(
          name: FitnessDashboardWidget.routeName,
          path: FitnessDashboardWidget.routePath,
          builder: (context, params) => FitnessDashboardWidget(),
        ),
        FFRoute(
          name: FoodCalorieWidget.routeName,
          path: FoodCalorieWidget.routePath,
          builder: (context, params) => FoodCalorieWidget(),
        ),
        FFRoute(
          name: SleepTrackerWidget.routeName,
          path: SleepTrackerWidget.routePath,
          builder: (context, params) => SleepTrackerWidget(),
        ),
        FFRoute(
          name: FoodTrackerWidget.routeName,
          path: FoodTrackerWidget.routePath,
          builder: (context, params) => FoodTrackerWidget(),
        ),
        FFRoute(
          name: DietPlannerWidget.routeName,
          path: DietPlannerWidget.routePath,
          builder: (context, params) => DietPlannerWidget(),
        ),
        FFRoute(
          name: HabitBuilderWidget.routeName,
          path: HabitBuilderWidget.routePath,
          builder: (context, params) => HabitBuilderWidget(),
        ),
        FFRoute(
          name: RoutineBuilderWidget.routeName,
          path: RoutineBuilderWidget.routePath,
          builder: (context, params) => RoutineBuilderWidget(),
        ),
        FFRoute(
          name: StressManagement2Widget.routeName,
          path: StressManagement2Widget.routePath,
          builder: (context, params) => StressManagement2Widget(),
        ),
        FFRoute(
          name: PlanFollowWidget.routeName,
          path: PlanFollowWidget.routePath,
          builder: (context, params) => PlanFollowWidget(),
        ),
        FFRoute(
          name: ExerciseYogaLibraryWidget.routeName,
          path: ExerciseYogaLibraryWidget.routePath,
          builder: (context, params) => ExerciseYogaLibraryWidget(),
        ),
        FFRoute(
          name: PostureImprovementWidget.routeName,
          path: PostureImprovementWidget.routePath,
          builder: (context, params) => PostureImprovementWidget(),
        ),
        FFRoute(
          name: MobilityWidget.routeName,
          path: MobilityWidget.routePath,
          builder: (context, params) => MobilityWidget(),
        ),
        FFRoute(
          name: StrengthTrainingWidget.routeName,
          path: StrengthTrainingWidget.routePath,
          builder: (context, params) => StrengthTrainingWidget(),
        ),
        FFRoute(
          name: ScienceBehindFitnessWidget.routeName,
          path: ScienceBehindFitnessWidget.routePath,
          builder: (context, params) => ScienceBehindFitnessWidget(),
        ),
        FFRoute(
          name: HomeGymWorkoutsWidget.routeName,
          path: HomeGymWorkoutsWidget.routePath,
          builder: (context, params) => HomeGymWorkoutsWidget(),
        ),
        FFRoute(
          name: FitnessAssesmentWidget.routeName,
          path: FitnessAssesmentWidget.routePath,
          builder: (context, params) => FitnessAssesmentWidget(),
        ),
        FFRoute(
          name: ShareYourSuccessWidget.routeName,
          path: ShareYourSuccessWidget.routePath,
          builder: (context, params) => ShareYourSuccessWidget(),
        ),
        FFRoute(
          name: BalanceJournalWidget.routeName,
          path: BalanceJournalWidget.routePath,
          builder: (context, params) => BalanceJournalWidget(),
        ),
        FFRoute(
          name: DiscoverPlansWidget.routeName,
          path: DiscoverPlansWidget.routePath,
          builder: (context, params) => DiscoverPlansWidget(),
        ),
        FFRoute(
          name: WeeklyFitnessPlanWidget.routeName,
          path: WeeklyFitnessPlanWidget.routePath,
          builder: (context, params) => WeeklyFitnessPlanWidget(),
        ),
        FFRoute(
          name: DoodleJournalWidget.routeName,
          path: DoodleJournalWidget.routePath,
          builder: (context, params) => DoodleJournalWidget(),
        ),
        FFRoute(
          name: MentalHealthDashboardWidget.routeName,
          path: MentalHealthDashboardWidget.routePath,
          builder: (context, params) => MentalHealthDashboardWidget(),
        ),
        FFRoute(
          name: HealthcareDashboardWidget.routeName,
          path: HealthcareDashboardWidget.routePath,
          builder: (context, params) => HealthcareDashboardWidget(),
        ),
        FFRoute(
          name: DlaryEntryWidget.routeName,
          path: DlaryEntryWidget.routePath,
          builder: (context, params) => DlaryEntryWidget(
            ref: params.getParam(
              'ref',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['diaries'],
            ),
          ),
        ),
        FFRoute(
          name: MedicineReminderWidget.routeName,
          path: MedicineReminderWidget.routePath,
          builder: (context, params) => MedicineReminderWidget(),
        ),
        FFRoute(
          name: ProfilePageWidget.routeName,
          path: ProfilePageWidget.routePath,
          builder: (context, params) => ProfilePageWidget(),
        ),
        FFRoute(
          name: StepCounterWidget.routeName,
          path: StepCounterWidget.routePath,
          builder: (context, params) => StepCounterWidget(),
        ),
        FFRoute(
          name: WaterReminderWidget.routeName,
          path: WaterReminderWidget.routePath,
          builder: (context, params) => WaterReminderWidget(),
        ),
        FFRoute(
          name: TreePoseWidget.routeName,
          path: TreePoseWidget.routePath,
          builder: (context, params) => TreePoseWidget(),
        ),
        FFRoute(
          name: DownwarddogPoseWidget.routeName,
          path: DownwarddogPoseWidget.routePath,
          builder: (context, params) => DownwarddogPoseWidget(),
        ),
        FFRoute(
          name: TadassanaWidget.routeName,
          path: TadassanaWidget.routePath,
          builder: (context, params) => TadassanaWidget(),
        ),
        FFRoute(
          name: WarriorPoseWidget.routeName,
          path: WarriorPoseWidget.routePath,
          builder: (context, params) => WarriorPoseWidget(),
        ),
        FFRoute(
          name: GoddessPoseWidget.routeName,
          path: GoddessPoseWidget.routePath,
          builder: (context, params) => GoddessPoseWidget(),
        ),
        FFRoute(
          name: PlankWidget.routeName,
          path: PlankWidget.routePath,
          builder: (context, params) => PlankWidget(),
        )
      ].map((r) => r.toRoute(appStateNotifier)).toList(),
      observers: [routeObserver],
    );

extension NavParamExtensions on Map<String, String?> {
  Map<String, String> get withoutNulls => Map.fromEntries(
        entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
}

extension NavigationExtensions on BuildContext {
  void goNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : goNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void pushNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : pushNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void safePop() {
    // If there is only one route on the stack, navigate to the initial
    // page instead of popping.
    if (canPop()) {
      pop();
    } else {
      go('/');
    }
  }
}

extension GoRouterExtensions on GoRouter {
  AppStateNotifier get appState => AppStateNotifier.instance;
  void prepareAuthEvent([bool ignoreRedirect = false]) =>
      appState.hasRedirect() && !ignoreRedirect
          ? null
          : appState.updateNotifyOnAuthChange(false);
  bool shouldRedirect(bool ignoreRedirect) =>
      !ignoreRedirect && appState.hasRedirect();
  void clearRedirectLocation() => appState.clearRedirectLocation();
  void setRedirectLocationIfUnset(String location) =>
      appState.updateNotifyOnAuthChange(false);
}

extension _GoRouterStateExtensions on GoRouterState {
  Map<String, dynamic> get extraMap =>
      extra != null ? extra as Map<String, dynamic> : {};
  Map<String, dynamic> get allParams => <String, dynamic>{}
    ..addAll(pathParameters)
    ..addAll(uri.queryParameters)
    ..addAll(extraMap);
  TransitionInfo get transitionInfo => extraMap.containsKey(kTransitionInfoKey)
      ? extraMap[kTransitionInfoKey] as TransitionInfo
      : TransitionInfo.appDefault();
}

class FFParameters {
  FFParameters(this.state, [this.asyncParams = const {}]);

  final GoRouterState state;
  final Map<String, Future<dynamic> Function(String)> asyncParams;

  Map<String, dynamic> futureParamValues = {};

  // Parameters are empty if the params map is empty or if the only parameter
  // present is the special extra parameter reserved for the transition info.
  bool get isEmpty =>
      state.allParams.isEmpty ||
      (state.allParams.length == 1 &&
          state.extraMap.containsKey(kTransitionInfoKey));
  bool isAsyncParam(MapEntry<String, dynamic> param) =>
      asyncParams.containsKey(param.key) && param.value is String;
  bool get hasFutures => state.allParams.entries.any(isAsyncParam);
  Future<bool> completeFutures() => Future.wait(
        state.allParams.entries.where(isAsyncParam).map(
          (param) async {
            final doc = await asyncParams[param.key]!(param.value)
                .onError((_, __) => null);
            if (doc != null) {
              futureParamValues[param.key] = doc;
              return true;
            }
            return false;
          },
        ),
      ).onError((_, __) => [false]).then((v) => v.every((e) => e));

  dynamic getParam<T>(
    String paramName,
    ParamType type, {
    bool isList = false,
    List<String>? collectionNamePath,
  }) {
    if (futureParamValues.containsKey(paramName)) {
      return futureParamValues[paramName];
    }
    if (!state.allParams.containsKey(paramName)) {
      return null;
    }
    final param = state.allParams[paramName];
    // Got parameter from `extras`, so just directly return it.
    if (param is! String) {
      return param;
    }
    // Return serialized value.
    return deserializeParam<T>(
      param,
      type,
      isList,
      collectionNamePath: collectionNamePath,
    );
  }
}

class FFRoute {
  const FFRoute({
    required this.name,
    required this.path,
    required this.builder,
    this.requireAuth = false,
    this.asyncParams = const {},
    this.routes = const [],
  });

  final String name;
  final String path;
  final bool requireAuth;
  final Map<String, Future<dynamic> Function(String)> asyncParams;
  final Widget Function(BuildContext, FFParameters) builder;
  final List<GoRoute> routes;

  GoRoute toRoute(AppStateNotifier appStateNotifier) => GoRoute(
        name: name,
        path: path,
        redirect: (context, state) {
          if (appStateNotifier.shouldRedirect) {
            final redirectLocation = appStateNotifier.getRedirectLocation();
            appStateNotifier.clearRedirectLocation();
            return redirectLocation;
          }

          if (requireAuth && !appStateNotifier.loggedIn) {
            appStateNotifier.setRedirectLocationIfUnset(state.uri.toString());
            return '/landingPage';
          }
          return null;
        },
        pageBuilder: (context, state) {
          fixStatusBarOniOS16AndBelow(context);
          final ffParams = FFParameters(state, asyncParams);
          final page = ffParams.hasFutures
              ? FutureBuilder(
                  future: ffParams.completeFutures(),
                  builder: (context, _) => builder(context, ffParams),
                )
              : builder(context, ffParams);
          final child = appStateNotifier.loading
              ? Center(
                  child: SizedBox(
                    width: 50.0,
                    height: 50.0,
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(
                        FlutterFlowTheme.of(context).primary,
                      ),
                    ),
                  ),
                )
              : page;

          final transitionInfo = state.transitionInfo;
          return transitionInfo.hasTransition
              ? CustomTransitionPage(
                  key: state.pageKey,
                  child: child,
                  transitionDuration: transitionInfo.duration,
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) =>
                          PageTransition(
                    type: transitionInfo.transitionType,
                    duration: transitionInfo.duration,
                    reverseDuration: transitionInfo.duration,
                    alignment: transitionInfo.alignment,
                    child: child,
                  ).buildTransitions(
                    context,
                    animation,
                    secondaryAnimation,
                    child,
                  ),
                )
              : MaterialPage(key: state.pageKey, child: child);
        },
        routes: routes,
      );
}

class TransitionInfo {
  const TransitionInfo({
    required this.hasTransition,
    this.transitionType = PageTransitionType.fade,
    this.duration = const Duration(milliseconds: 300),
    this.alignment,
  });

  final bool hasTransition;
  final PageTransitionType transitionType;
  final Duration duration;
  final Alignment? alignment;

  static TransitionInfo appDefault() => TransitionInfo(hasTransition: false);
}

class RootPageContext {
  const RootPageContext(this.isRootPage, [this.errorRoute]);
  final bool isRootPage;
  final String? errorRoute;

  static bool isInactiveRootPage(BuildContext context) {
    final rootPageContext = context.read<RootPageContext?>();
    final isRootPage = rootPageContext?.isRootPage ?? false;
    final location = GoRouterState.of(context).uri.toString();
    return isRootPage &&
        location != '/' &&
        location != rootPageContext?.errorRoute;
  }

  static Widget wrap(Widget child, {String? errorRoute}) => Provider.value(
        value: RootPageContext(true, errorRoute),
        child: child,
      );
}

extension GoRouterLocationExtension on GoRouter {
  String getCurrentLocation() {
    final RouteMatch lastMatch = routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : routerDelegate.currentConfiguration;
    return matchList.uri.toString();
  }
}
