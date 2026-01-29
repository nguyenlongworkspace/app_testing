package com.example.gps_testing_app

import android.Manifest
import android.content.Context
import android.content.pm.PackageManager
import android.location.Location
import android.location.LocationListener
import android.location.LocationManager
import android.os.Bundle
import androidx.core.app.ActivityCompat
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity(), LocationListener {
    private val CHANNEL = "com.example.gps_testing_app/gps"
    private var locationManager: LocationManager? = null
    private var lastLocation: Location? = null

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        locationManager = getSystemService(Context.LOCATION_SERVICE) as LocationManager
        startLocationUpdates()
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "getLocation" -> {
                    val location = lastLocation ?: getLastKnownLocation()
                    if (location != null) {
                        android.util.Log.d("GPS", "Returning location: ${location.latitude}, ${location.longitude}")
                        val pos = mapOf(
                            "latitude" to location.latitude,
                            "longitude" to location.longitude
                        )
                        result.success(pos)
                    } else {
                        android.util.Log.d("GPS", "Location is null, requesting updates...")
                        // Attempt to start updates if null
                        startLocationUpdates()
                        result.error("UNAVAILABLE", "Location not yet available. Please check if you are indoors or if GPS is enabled.", null)
                    }
                }
                "getGpsStatus" -> {
                    result.success(isGpsEnabled())
                }
                else -> {
                    result.notImplemented()
                }
            }
        }
    }

    private fun isGpsEnabled(): Boolean {
        return try {
            locationManager?.isProviderEnabled(LocationManager.GPS_PROVIDER) == true ||
            locationManager?.isProviderEnabled(LocationManager.NETWORK_PROVIDER) == true
        } catch (e: Exception) {
            false
        }
    }

    private fun startLocationUpdates() {
        if (ActivityCompat.checkSelfPermission(this, Manifest.permission.ACCESS_FINE_LOCATION) != PackageManager.PERMISSION_GRANTED &&
            ActivityCompat.checkSelfPermission(this, Manifest.permission.ACCESS_COARSE_LOCATION) != PackageManager.PERMISSION_GRANTED) {
            android.util.Log.d("GPS", "Permissions not granted yet")
            ActivityCompat.requestPermissions(this, arrayOf(Manifest.permission.ACCESS_FINE_LOCATION, Manifest.permission.ACCESS_COARSE_LOCATION), 100)
            return
        }
        
        try {
            val providers = listOf(
                LocationManager.GPS_PROVIDER,
                LocationManager.NETWORK_PROVIDER,
                LocationManager.PASSIVE_PROVIDER
            )
            
            for (provider in providers) {
                if (locationManager?.isProviderEnabled(provider) == true) {
                    android.util.Log.d("GPS", "Starting updates for provider: $provider")
                    locationManager?.requestLocationUpdates(provider, 2000L, 0f, this)
                } else {
                    android.util.Log.d("GPS", "Provider disabled: $provider")
                }
            }
        } catch (e: Exception) {
            android.util.Log.e("GPS", "Error starting updates: ${e.message}")
        }
    }

    override fun onRequestPermissionsResult(requestCode: Int, permissions: Array<out String>, grantResults: IntArray) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        if (requestCode == 100 && grantResults.isNotEmpty() && grantResults[0] == PackageManager.PERMISSION_GRANTED) {
            startLocationUpdates()
        }
    }

    private fun getLastKnownLocation(): Location? {
        try {
            val providers = locationManager?.getProviders(true) ?: return null
            var bestLocation: Location? = null
            for (provider in providers) {
                val l = locationManager?.getLastKnownLocation(provider) ?: continue
                if (bestLocation == null || l.accuracy < bestLocation.accuracy) {
                    bestLocation = l
                }
            }
            return bestLocation
        } catch (e: SecurityException) {
            return null
        }
    }

    override fun onLocationChanged(location: Location) {
        android.util.Log.d("GPS", "onLocationChanged: ${location.latitude}, ${location.longitude}")
        lastLocation = location
    }

    override fun onStatusChanged(provider: String?, status: Int, extras: Bundle?) {}
    override fun onProviderEnabled(provider: String) {}
    override fun onProviderDisabled(provider: String) {}
}
