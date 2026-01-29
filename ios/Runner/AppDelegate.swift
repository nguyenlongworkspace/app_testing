import Flutter
import UIKit
import CoreLocation

@UIApplicationMain
@objc class AppDelegate: FlutterAppDelegate, CLLocationManagerDelegate {
  private let locationManager = CLLocationManager()
  private var lastLocation: CLLocation?

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    let controller : FlutterViewController = window?.rootViewController as! FlutterViewController
    let gpsChannel = FlutterMethodChannel(name: "com.example.gps_testing_app/gps",
                                              binaryMessenger: controller.binaryMessenger)
    
    locationManager.delegate = self
    locationManager.requestWhenInUseAuthorization()
    locationManager.startUpdatingLocation()

    gpsChannel.setMethodCallHandler({
      (call: FlutterMethodCall, result: @escaping FlutterResult) -> Void in
      if call.method == "getLocation" {
        if let location = self.lastLocation {
          result([
            "latitude": location.coordinate.latitude,
            "longitude": location.coordinate.longitude
          ])
        } else {
          result(FlutterError(code: "UNAVAILABLE", message: "Location not available", details: nil))
        }
      } else if call.method == "getGpsStatus" {
        let status = CLLocationManager.locationServicesEnabled() && 
                     (CLLocationManager.authorizationStatus() == .authorizedAlways || 
                      CLLocationManager.authorizationStatus() == .authorizedWhenInUse)
        result(status)
      } else {
        result(FlutterMethodNotImplemented)
      }
    })

    GeneratedPluginRegistrant.register(with: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
    lastLocation = locations.last
  }
}
