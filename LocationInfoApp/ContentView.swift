//
//  ContentView.swift
//  LocationInfoApp
//
//  Created by Vignesh Chowdary on 25/02/26.
//

import SwiftUI

struct ContentView: View {
    
    @StateObject private var locationManager = LocationManager()
    
    var body: some View {
        VStack(spacing: 20) {
            
            Text("Location Info")
                .font(.title)
                .bold()
            
            if let lat = locationManager.latitude,
               let lon = locationManager.longitude,
               let acc = locationManager.accuracy {
                
                Text("Latitude: \(lat)")
                Text("Longitude: \(lon)")
                Text("Accuracy: \(acc) meters")
                
            } else {
                Text("Location not available")
                    .foregroundColor(.gray)
            }
            
            Button("Get Location") {
                locationManager.requestLocation()
            }
            .padding()
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(10)
        }
        .padding()
        .alert("Permission Denied",
               isPresented: $locationManager.permissionDenied) {
            
            Button("Open Settings") {
                if let url = URL(string: UIApplication.openSettingsURLString) {
                    UIApplication.shared.open(url)
                }
            }
            
            Button("Cancel", role: .cancel) { }
            
        } message: {
            Text("Please enable location access in Settings.")
        }
    }
}

#Preview {
    ContentView()
}
