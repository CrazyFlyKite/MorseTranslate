//
//  TableView.swift
//  MorseTranslate
//
//  Created by Artem Karpenko on 19.07.2022.
//

import SwiftUI

struct TableView: View {
    
    @State private var language: TableLanguage = .english
    
    var body: some View {
        VStack {
            // MARK: Language Picker
            Picker("", selection: $language) {
                ForEach(TableLanguage.allCases, id: \.self) {
                    Text($0.rawValue)
                }
            }
            .pickerStyle(SegmentedPickerStyle())
            .padding(.horizontal, 10)
            
            Spacer()
            
            // MARK: Table
            ChosenTableView(chosenLanguage: language)
            
            Spacer()
        }
        .navigationTitle("Table")
    }
}

struct ChosenTableView: View {
    
    var chosenLanguage: TableLanguage
    
    var body: some View {
        switch chosenLanguage {
        case .english:
            EnglishTableView()
        case .spanish:
            SpanishTableView()
        case .russian:
            RussianTableView()
        case .ukrainian:
            UkranianTableView()
        }
    }
}

struct SymbolCharacter: View {
    
    var char: String
    
    var body: some View {
        Text(char)
            .bold()
            .font(.headline)
            .frame(width: 30, height: 30)
            .background(Color("ButtonColor"))
            .cornerRadius(10)
    }
}

struct TransactionCharacter: View {
    
    var translation: String
    
    var body: some View {
        Text(translation.replacingOccurrences(of: "0", with: "·")
            .replacingOccurrences(of: "1", with: "-"))
        .bold()
        .font(.title3)
        .frame(width: 60, height: 30)
        .background(Color("NumsButtonColor"))
        .cornerRadius(10)
    }
}



struct TableView_Previews: PreviewProvider {
    static var previews: some View {
        TableView()
    }
}
