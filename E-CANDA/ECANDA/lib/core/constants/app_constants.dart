class AppConstants {
  static const String appName = 'ECANDA';
  static const String appVersion = '2.0.0';
  
  static const int minAndroidVersion = 23;
  static const int minIosVersion = 15;
  
  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
  
  static const int maxCartItems = 99;
  static const int maxProductImages = 10;
  
  static const double defaultDeliveryFee = 500;
  static const double freeDeliveryThreshold = 25000;
  
  static const double minVendorRating = 0;
  static const double maxVendorRating = 5;
  
  static const String moovMoneyApiUrl = 'https://api.moov-money.ga';
  static const String airtelMoneyApiUrl = 'https://api.airtelmoney.ga';
  
  static const List<String> gabonCities = [
    'Libreville',
    'Port-Gentil',
    'Franceville',
    'Owendo',
    'Akanda',
    'Lambaréné',
    'Mouanda',
    'Koulamoutou',
    'Makokou',
    'Bitam',
  ];
  
  static const Map<String, double> cityCoordinates = {
    'Libreville': 0.4062,
    'Port-Gentil': -0.7217,
    'Franceville': -1.5696,
  };
}