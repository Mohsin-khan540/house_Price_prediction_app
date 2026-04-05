//
//  resultView.swift
//  daily Practice
//
//  Created by Mohsin khan on 03/04/2026.
//

import SwiftUI

struct ResultView: View {
    let predictedPrice: String
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        VStack(spacing: 30) {
            Spacer()
            
            Image(systemName: "house.fill")
                .font(.system(size: 80))
                .foregroundColor(.blue)
            
            Text("Estimated Sale Price")
                .font(.title2)
                .foregroundColor(.secondary)
            
            Text(predictedPrice)
                .font(.system(size: 48, weight: .bold, design: .rounded))
                .foregroundColor(.green)
            
            Text("Based on the details you provided")
                .font(.caption)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
            
            Spacer()
            
            Button(action: { dismiss() }) {
                HStack {
                    Image(systemName: "arrow.left.circle.fill")
                    Text("Predict Another")
                        .fontWeight(.semibold)
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(14)
            }
            .padding()
        }
        .navigationTitle("Result")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
    }
}
#Preview {
   ResultView(predictedPrice: "")
}
