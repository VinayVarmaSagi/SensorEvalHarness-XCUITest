//
//  ContentView.swift
//  SensorEvalHarness
//
//  Created by Vinay Varma Sagi on 11/28/26.
//
import SwiftUI

struct ContentView: View {
    @State private var streamStatus = "Idle"
    @State private var samplingRateHz = "50 Hz"
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Text("Sensor Telemetry Harness")
                    .font(.title2)
                    .bold()
                    .accessibilityIdentifier("main_header_label")
                
                VStack(spacing: 12) {
                    Text("Stream Status: \(streamStatus)")
                        .accessibilityIdentifier("stream_status_label")
                    
                    Text("Target Rate: \(samplingRateHz)")
                        .accessibilityIdentifier("sampling_rate_label")
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(10)
                
                Button("Start IMU Stream") {
                    streamStatus = "Streaming (Active)"
                }
                .buttonStyle(.borderedProminent)
                .accessibilityIdentifier("start_stream_button")
                
                NavigationLink("Sensor Diagnostics & Calibration") {
                    DiagnosticsView()
                }
                .accessibilityIdentifier("open_diagnostics_link")
            }
            .padding()
            .navigationTitle("Sensor Capture")
        }
    }
}

struct DiagnosticsView: View {
    @State private var calibrationMessage = "Baseline Unverified"
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Hardware Calibration Check")
                .font(.headline)
                .accessibilityIdentifier("diagnostics_header_label")
            
            Text(calibrationMessage)
                .foregroundColor(.secondary)
                .accessibilityIdentifier("calibration_status_label")
            
            Button("Verify Accelerometer Drift") {
                calibrationMessage = "Drift Within Threshold (0.002g)"
            }
            .buttonStyle(.bordered)
            .accessibilityIdentifier("verify_drift_button")
        }
        .padding()
        .navigationTitle("Diagnostics")
    }
}

