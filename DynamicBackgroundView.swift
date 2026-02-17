//
//  DynamicBackgroundView.swift
//  Instafilter
//
//  Created by Mohit Sengar on 17/02/26.
//

import SwiftUI

struct DynamicBackgroundView: View {
    @State private var showingConfirmaton = false
    @State private var backgroundColor = Color.white
    
    var body: some View {
        Button("Tap here to change background!"){
            showingConfirmaton.toggle()
        }
        .foregroundStyle(.black)
        .frame(width: 300, height: 300)
        .background(backgroundColor)
        .confirmationDialog("Change background", isPresented: $showingConfirmaton) {
            Button("Red"){ backgroundColor = .red }
            Button("Blue"){ backgroundColor = .blue }
            Button("Green"){ backgroundColor = .green }
            Button("Cancel", role:.cancel){ }
        } message: {
            Text("Select a new color.")
        }
    }
}

#Preview {
    DynamicBackgroundView()
}
