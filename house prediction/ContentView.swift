//
//  ContentView.swift
//  daily Practice
//
//  Created by Mohsin khan on 21/02/2026.
//

//
//  ContentView.swift
//  daily Practice
//
//  Created by Mohsin khan on 21/02/2026.
//

import SwiftUI
import CoreML

struct ContentView: View {

    @State private var overallQual: Double = 5
    @State private var yearBuilt: String = "2000"
    @State private var totalBsmtSF: String = "800"
    @State private var grLivArea: String = "1500"
    @State private var fullBath: Double = 2
    @State private var totRmsAbvGrd: Double = 6
    @State private var garageCars: Double = 2
    
    @State private var predictedPrice: String = ""
    @State private var showResult: Bool = false
    @State private var errorMessage: String = ""
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    
                    // Header Card
                    VStack(spacing: 6) {
                        Image(systemName: "house.fill")
                            .font(.system(size: 44))
                            .foregroundColor(.blue)
                        Text("House Price Predictor")
                            .font(.title2)
                            .fontWeight(.bold)
                        Text("Enter house details to estimate sale price")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color(.systemGray6))
                    .cornerRadius(16)
                    
                
                    GroupBox(label: Label("Quality & Condition", systemImage: "star.fill")) {
                        VStack(spacing: 16) {
                            SliderRow(
                                title: "Overall Quality",
                                value: $overallQual,
                                range: 1...10,
                                step: 1,
                                unit: "/ 10"
                            )
                            SliderRow(
                                title: "Full Bathrooms",
                                value: $fullBath,
                                range: 0...4,
                                step: 1,
                                unit: ""
                            )
                            SliderRow(
                                title: "Total Rooms (Above Ground)",
                                value: $totRmsAbvGrd,
                                range: 2...14,
                                step: 1,
                                unit: " rooms"
                            )
                            SliderRow(
                                title: "Garage Cars Capacity",
                                value: $garageCars,
                                range: 0...4,
                                step: 1,
                                unit: " cars"
                            )
                        }
                        .padding(.top, 8)
                    }
                    
                    // MARK: - Text Field Inputs
                    GroupBox(label: Label("Size & Year", systemImage: "ruler")) {
                        VStack(spacing: 14) {
                            InputRow(title: "Year Built", placeholder: "e.g. 1990", value: $yearBuilt, unit: "year")
                            InputRow(title: "Total Basement SF", placeholder: "e.g. 800", value: $totalBsmtSF, unit: "sq ft")
                            InputRow(title: "Living Area (Above Ground)", placeholder: "e.g. 1500", value: $grLivArea, unit: "sq ft")
                        }
                        .padding(.top, 8)
                    }
                    
                    // MARK: - Predict Button
                    Button(action: predict) {
                        HStack {
                            Image(systemName: "dollarsign.circle.fill")
                            Text("Predict Sale Price")
                                .fontWeight(.semibold)
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(14)
                    }
                   
                    
                    // Error message
                    if !errorMessage.isEmpty {
                        Text(errorMessage)
                            .foregroundColor(.red)
                            .font(.caption)
                    }
                    
                }
                .padding()
            }
            .navigationTitle("Home Estimator")
            .navigationBarTitleDisplayMode(.inline)
            .navigationDestination(isPresented: $showResult){
               ResultView(predictedPrice: predictedPrice)
            }
        }
    }
    
    // MARK: - Prediction Logic
    func predict() {
        errorMessage = ""
        
        guard let yearBuiltVal = Int(yearBuilt),
              let totalBsmtSFVal = Int(totalBsmtSF),
              let grLivAreaVal = Int(grLivArea) else {
            errorMessage = "Please enter valid numbers for Year, Basement SF, and Living Area."
            return
        }
        
        do {
            let config = MLModelConfiguration()
            let model = try House_price_predictions_1(configuration: config)
            
            let input = House_price_predictions_1Input(
                OverallQual: Int64(Int(overallQual)),
                YearBuilt: Int64(yearBuiltVal),
                TotalBsmtSF: Int64(totalBsmtSFVal),
                GrLivArea: Int64(grLivAreaVal),
                FullBath: Int64(Int(fullBath)),
                TotRmsAbvGrd: Int64(Int(totRmsAbvGrd)),
                GarageCars: Int64(Int(garageCars))
            )
            
            let output = try model.prediction(input: input)
            let price = output.SalePrice
            
            let formatter = NumberFormatter()
            formatter.numberStyle = .currency
            formatter.currencyCode = "USD"
            formatter.maximumFractionDigits = 0
            
            predictedPrice = formatter.string(from: NSNumber(value: price)) ?? "$\(Int(price))"
            
            withAnimation(.spring()) {
                showResult = true
            }
            
        } catch {
            errorMessage = "Prediction failed: \(error.localizedDescription)"
        }
    }
}

// MARK: - Reusable Slider Row
struct SliderRow: View {
    let title: String
    @Binding var value: Double
    let range: ClosedRange<Double>
    let step: Double
    let unit: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack {
                Text(title)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                Spacer()
                Text("\(Int(value))\(unit)")
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundColor(.primary)
            }
            Slider(value: $value, in: range, step: step)
                .accentColor(.blue)
        }
    }
}

// MARK: - Reusable Text Input Row
struct InputRow: View {
    let title: String
    let placeholder: String
    @Binding var value: String
    let unit: String
    
    var body: some View {
        HStack {
            Text(title)
                .font(.subheadline)
                .foregroundColor(.secondary)
            Spacer()
            TextField(placeholder, text: $value)
                .keyboardType(.numberPad)
                .multilineTextAlignment(.trailing)
                .frame(width: 100)
            Text(unit)
                .font(.caption)
                .foregroundColor(.secondary)
        }
    }
}

#Preview {
    ContentView()
}
