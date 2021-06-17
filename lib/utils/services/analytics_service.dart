import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_analytics/observer.dart';

class AnalyticsService {
  static FirebaseAnalytics firebaseAnalytics = FirebaseAnalytics();
  static FirebaseAnalyticsObserver firebaseAnalyticsObserver =
      FirebaseAnalyticsObserver(analytics: firebaseAnalytics);

  FirebaseAnalytics get analytics {
    return firebaseAnalytics;
  }

  FirebaseAnalyticsObserver get observer {
    return firebaseAnalyticsObserver;
  }
}
