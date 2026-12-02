/// Application-wide constants and demo defaults for FleetFlow.
abstract final class AppConstants {
  static const String appName = 'FleetFlow';
  static const String appTagline = 'Logistics & Last-Mile Delivery';
  static const String appVersion = '1.0.0-poc';

  // Demo driver credentials (mock authentication only; no production secret).
  static const String demoDriverId = 'DRV-2048';
  static const String demoDriverEmail = 'driver@fleetflow.io';
  static const String demoDriverPassword = 'password123';
  static const String demoDriverName = 'Marcus Vance';
  static const String demoDriverPhone = '+1 (415) 555-0194';
  static const String demoVehicleModel = 'Ford E-Transit Cargo Van';
  static const String demoVehiclePlate = 'CA-8FLT-42';
  static const String demoLicenseNumber = 'CDL-B-994120';

  // Networking configuration (stubbed for future REST API integration).
  static const String apiBaseUrl = 'https://api.fleetflow.example.com/v1';
  static const Duration apiTimeout = Duration(seconds: 15);

  // OpenStreetMap tile configuration (free public tile server, no API key).
  static const String osmTileUrl =
      'https://tile.openstreetmap.org/{z}/{x}/{y}.png';
  static const String osmUserAgentPackageName = 'com.fleetflow.fleetflow';

  // Default map center (San Francisco Bay Area logistics corridor).
  static const double defaultMapLat = 37.7749;
  static const double defaultMapLng = -122.4194;
  static const double defaultMapZoom = 11.8;

  // Common delivery failure reasons.
  static const List<String> failureReasons = [
    'Customer unavailable at address',
    'Incorrect or incomplete delivery address',
    'Recipient refused delivery',
    'Access restricted / gate locked',
    'Package damaged in transit',
  ];
}
