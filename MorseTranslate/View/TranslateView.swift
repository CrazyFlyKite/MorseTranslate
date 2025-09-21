//
//  TranslateView.swift
//  MorseTranslate
//
//  Created by Artem Karpenko on 07.06.2022.
//

import SwiftUI

struct TranslateView: View {
    
    @State private var input: String = ""
    @State private var output: String = ""
    @State private var delay: Float = 2.5
    
    var body: some View {
        Form {
            // MARK: Input Field
            Section(LocalizedStringKey("InputText")) {
                TextEditor(text: $input)
            }
            
            // MARK: Output Field
            Section (LocalizedStringKey("OutputText")) {
                TextEditor(text: $output)
                    .font(.headline)
            }
            
            // MARK: Button "Play Sound"
            Section {
                Button {
                    playSound()
                } label: {
                    Label(LocalizedStringKey("PlaySoundText"), systemImage: "play.circle")
                        .font(.headline)
                }
                
                // MARK: Delay Text
                Text("Delay: \(NSString(format: "%.1f", delay)) sec")
                
                // MARK: Delay Slider
                Slider(value: $delay, in: 2...4)
            }
        }
        .navigationTitle(LocalizedStringKey("Title3"))
        .onChange(of: input) { value in
            translateText(inputText: value)
        }
    }
    
    func translateText(inputText: String) { // Translator
        var s = ""
        
        for i in inputText {
            s += translationsList[i.uppercased()] ?? "✕"
            s += " "
        }
        
        output = s
    }
    
    func playSound() { // Sounds Player
        for i in input {
            if i == " " {
                sleep(1)
                continue
            }
            
            SoundManager.instance.playSound(withName: soundFilesNames[i.uppercased()] ?? "")
            
            sleep(UInt32(delay))
        }
    }
}

struct TranslateView_Previews: PreviewProvider {
    static var previews: some View {
        TranslateView()
    }
}
