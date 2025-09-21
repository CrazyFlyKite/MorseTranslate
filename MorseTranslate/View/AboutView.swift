//
//  AboutView.swift
//  MorseTranslate
//
//  Created by Artem Karpenko on 12.05.2022.
//

import SwiftUI

struct AboutView: View {
    var body: some View {
        VStack {
            // MARK: Text
            Text(LocalizedStringKey("About"))
                .font(.subheadline)
                .padding()
            
            Spacer()
        }
        .navigationTitle(LocalizedStringKey("Title2"))
    }
}

struct AboutView_Previews: PreviewProvider {
    static var previews: some View {
        AboutView()
    }
}
