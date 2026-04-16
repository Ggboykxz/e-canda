import 'package:firebase_core/firebase_core.dart' as firebase_core;
import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:cloud_firestore/cloud_firestore.dart' as cloud_firestore;
import 'package:firebase_storage/firebase_storage.dart' as firebase_storage;
import 'package:firebase_messaging/firebase_messaging.dart' as firebase_messaging;
import 'package:firebase_analytics/firebase_analytics.dart' as firebase_analytics;
import 'package:firebase_crashlytics/firebase_crashlytics.dart' as firebase_crashlytics;
import 'package:firebase_remote_config/firebase_remote_config.dart' as firebase_remote_config;

class FirebaseService {
  static final FirebaseService _instance = FirebaseService._internal();
  factory FirebaseService() => _instance;
  FirebaseService._internal();

  firebase_core.FirebaseApp? _app;
  firebase_auth.FirebaseAuth? _auth;
  cloud_firestore.FirebaseFirestore? _firestore;
  firebase_storage.FirebaseStorage? _storage;
  firebase_messaging.FirebaseMessaging? _messaging;
  firebase_analytics.FirebaseAnalytics? _analytics;
  firebase_crashlytics.FirebaseCrashlytics? _crashlytics;
  firebase_remote_config.FirebaseRemoteConfig? _remoteConfig;

  bool get isInitialized => _app != null;

  Future<void> initialize() async {
    if (_app != null) return;

    _app = await firebase_core.Firebase.initializeApp();
    _auth = firebase_auth.FirebaseAuth.instance;
    _firestore = cloud_firestore.FirebaseFirestore.instance;
    _storage = firebase_storage.FirebaseStorage.instance;
    _messaging = firebase_messaging.FirebaseMessaging.instance;
    _analytics = firebase_analytics.FirebaseAnalytics.instance;
    _crashlytics = firebase_crashlytics.FirebaseCrashlytics.instance;
    _remoteConfig = firebase_remote_config.FirebaseRemoteConfig.instance;

    await _remoteConfig!.setDefaults({
      'min_app_version': '2.0.0',
      'force_update': false,
      'maintenance_mode': false,
    });

    _crashlytics!.setCrashlyticsCollectionEnabled(true);
  }

  firebase_auth.FirebaseAuth get auth => _auth!;
  cloud_firestore.FirebaseFirestore get firestore => _firestore!;
  firebase_storage.FirebaseStorage get storage => _storage!;
  firebase_messaging.FirebaseMessaging get messaging => _messaging!;
  firebase_analytics.FirebaseAnalytics get analytics => _analytics!;
  firebase_remote_config.FirebaseRemoteConfig get remoteConfig => _remoteConfig!;

  Future<void> requestNotificationPermission() async {
    await _messaging!.requestPermission(
      alert: true,
      announcement: true,
      badge: true,
      carPlay: true,
      criticalAlert: true,
      provisional: true,
      sound: true,
    );
  }

  Future<String?> getToken() async {
    return await _messaging!.getToken();
  }

  Future<void> subscribeToTopic(String topic) async {
    await _messaging!.subscribeToTopic(topic);
  }

  Future<void> unsubscribeFromTopic(String topic) async {
    await _messaging!.unsubscribeFromTopic(topic);
  }

  Future<bool> isMaintenanceMode() async {
    await _remoteConfig!.fetchAndActivate();
    return _remoteConfig!.getBool('maintenance_mode');
  }

  Future<String> getMinAppVersion() async {
    await _remoteConfig!.fetchAndActivate();
    return _remoteConfig!.getString('min_app_version');
  }

  Stream<firebase_auth.User?> get authStateChanges => _auth!.authStateChanges();
  Stream<cloud_firestore.QuerySnapshot> get orders => _firestore!.collection('orders').snapshots();
  Stream<cloud_firestore.QuerySnapshot> get users => _firestore!.collection('users').snapshots();
  Stream<cloud_firestore.QuerySnapshot> get products => _firestore!.collection('products').snapshots();
  Stream<cloud_firestore.QuerySnapshot> get shops => _firestore!.collection('shops').snapshots();
}