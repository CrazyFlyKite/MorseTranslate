//
//  AppView.swift
//  MorseTranslate
//
//  Created by Artem Karpenko on 24.05.2022.
//

import SwiftUI

struct AppView: View {
    
    @State private var language: Language = .english
    
    var body: some View {
        NavigationView {
            VStack {
                // MARK: Language Picker
                Picker("", selection: $language) { // Language picker
                    ForEach(Language.allCases, id: \.self) {
                        Text($0.rawValue)
                    }
                }
                .pickerStyle(SegmentedPickerStyle())
                .padding(.horizontal, 10)
                
                Spacer()
                
                // MARK: Keyboard
                ChosenKeyboardView(selectedKeyboard: language) // Keyboard
                
                Spacer()
            }
            .navigationTitle(LocalizedStringKey("Title1"))
            .toolbar {
                ToolbarItemGroup(placement: .navigationBarTrailing) {
                    NavigationLink(destination: TranslateView()) { // Go to Sentences Screen
                        Image(systemName: "arrow.triangle.2.circlepath")
                    }
                    
                    NavigationLink(destination: TableView()) {
                        Image(systemName: "square.grid.3x3")
                    }
                    
                    NavigationLink(destination: AboutView()) { // Go to About Screen
                        Image(systemName: "questionmark")
                    }
                }
            }
        }
    }
}

struct ChosenKeyboardView: View { // Keybord Chooser
    var selectedKeyboard: Language
    
    var body: some View {
        switch selectedKeyboard {
        case .english:
            EnglishKeyboardView()
        case .spanish:
            SpanishKeyboardView()
        case .russian:
            RussianKeyBoardView()
        case .ukrainian:
            UkranianKeyboardView()
        }
    }
}

struct KeyWithText: View { // Button
    var text: String
    
    var body: some View {
        Text(text)
            .bold()
            .font(.title3)
            .frame(width: 42, height: 42)
            .foregroundColor(Color(.label))
            .background(Color("ButtonColor"))
            .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
    }
}

struct KeyWithNumber: View { // Button with number
    var num: Int
    
    var body: some View {
        Text("\(num)")
            .bold()
            .font(.headline)
            .frame(width: 35, height: 35)
            .foregroundColor(Color(.label))
            .background(Color("NumsButtonColor"))
            .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
    }
}

struct AnotherKey: View { // Other button
    var text: String
    var color: Color
    
    var body: some View {
        Text(text)
            .bold()
            .font(.headline)
            .frame(width: 42, height: 42)
            .foregroundColor(Color(.label))
            .background(color)
            .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
    }
}

struct AppView_Previews: PreviewProvider {
    static var previews: some View {
        AppView()
    }
}

