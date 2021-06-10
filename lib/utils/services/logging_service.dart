import 'package:MobilityIntelMobileApp/utils/services/user_service.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:logging/logging.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart' show kDebugMode;

Future<void> setupLogging() async {
  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterError;

  var correlationId = UniqueKey();
  FirebaseCrashlytics.instance
      .setCustomKey('correlationId', correlationId.toString());

  Logger.root.level = Level.ALL;
  Logger.root.onRecord.listen(logging);

  FirebaseCrashlytics.instance.log("setupLogging");
}

logging(LogRecord rec) async {
  String msg = '${rec.level.name}: ${rec.time}: ${rec.message}';
  debugPrint(msg);

  var user = await UserService().getUser();
  FirebaseCrashlytics.instance.setUserIdentifier(user?.referenceId);

  if (rec.level == Level.SEVERE || rec.level == Level.SHOUT)
    await FirebaseCrashlytics.instance.recordError(rec.message, rec.stackTrace,
        reason: rec.error, fatal: rec.level == Level.SHOUT);
  else
    FirebaseCrashlytics.instance.log(msg);
}
