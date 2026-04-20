//
//  ContentView.swift
//  Actividad_10
//
//  Created by Luis Maco on 20.04.26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        AthletesListView(store: AthletesStore())
    }
}

#Preview {
    ContentView()
}
