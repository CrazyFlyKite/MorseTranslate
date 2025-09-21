//
//  EnglishKeyboardView.swift
//  MorseTranslate
//
//  Created by Artem Karpenko on 10.06.2022.
//

import SwiftUI

struct EnglishKeyboardView: View {
    
    @State private var text: String = "? : ?"
    @ObservedObject var flashlightСontrol = FlashlightController()
    
    struct Key {
        let symbol: String
        let code: String
        let sound: String
    }
    
    var body: some View {
        VStack(spacing: 6) {
            Text(text)
                .bold()
                .font(.largeTitle)
            
            HStack(spacing: 7) { // A B C D E F G
                Button {
                    buttonFunction(symbol: "A", code: "01", sound: "А")
                } label: { KeyWithText(text: "A") }
                
                Button {
                    buttonFunction(symbol: "B", code: "1000", sound: "Б")
                } label: { KeyWithText(text: "B") }
                
                Button {
                    buttonFunction(symbol: "C", code: "1010", sound: "Ц")
                } label: { KeyWithText(text: "C") }
                
                Button {
                    buttonFunction(symbol: "D", code: "100", sound: "Д")
                } label: { KeyWithText(text: "D") }
                
                Button {
                    buttonFunction(symbol: "E", code: "0", sound: "Е")
                } label: { KeyWithText(text: "E") }
                
                Button {
                    buttonFunction(symbol: "F", code: "0010", sound: "Ф")
                } label: { KeyWithText(text: "F") }
                
                Button {
                    buttonFunction(symbol: "G", code: "110", sound: "Г")
                } label: { KeyWithText(text: "G") }
            }
            
            HStack(spacing: 7) {
                Button {
                    buttonFunction(symbol: "H", code: "0000", sound: "Х")
                } label: { KeyWithText(text: "H") }
                
                Button {
                    buttonFunction(symbol: "I", code: "00", sound: "И")
                } label: { KeyWithText(text: "I") }
                
                Button {
                    buttonFunction(symbol: "J", code: "0111", sound: "Й")
                } label: { KeyWithText(text: "J") }
                
                Button {
                    buttonFunction(symbol: "K", code: "101", sound: "К")
                } label: { KeyWithText(text: "K") }
                
                Button {
                    buttonFunction(symbol: "L", code: "0100", sound: "Л")
                } label: { KeyWithText(text: "L") }
                
                Button {
                    buttonFunction(symbol: "M", code: "11", sound: "М")
                } label: { KeyWithText(text: "M") }
                
                Button {
                    buttonFunction(symbol: "N", code: "10", sound: "Н")
                } label: { KeyWithText(text: "N")}
            }
            
            HStack(spacing: 7) {
                Button {
                    buttonFunction(symbol: "O", code: "111", sound: "О")
                } label: { KeyWithText(text: "O") }
                
                Button {
                    buttonFunction(symbol: "P", code: "0110", sound: "П")
                } label: { KeyWithText(text: "P") }
                
                Button {
                    buttonFunction(symbol: "Q", code: "1101", sound: "Щ")
                } label: { KeyWithText(text: "Q") }
                
                Button {
                    buttonFunction(symbol: "R", code: "010", sound: "Р")
                } label: { KeyWithText(text: "R") }
                
                Button {
                    buttonFunction(symbol: "S", code: "000", sound: "С")
                } label: { KeyWithText(text: "S") }
                
                Button {
                    buttonFunction(symbol: "T", code: "1", sound: "Т")
                } label: { KeyWithText(text: "T") }
                
                Button {
                    buttonFunction(symbol: "U", code: "001", sound: "У")
                } label: { KeyWithText(text: "U") }
            }
            
            HStack(spacing: 7) {
                Button {
                    buttonFunction(symbol: "V", code: "0001", sound: "Ж")
                } label: { KeyWithText(text: "V") }
                
                Button {
                    buttonFunction(symbol: "W", code: "011", sound: "В")
                } label: { KeyWithText(text: "W") }
                
                Button {
                    buttonFunction(symbol: "X", code: "1001", sound: "Ь")
                } label: { KeyWithText(text: "X") }
                
                Button {
                    buttonFunction(symbol: "Y", code: "1011", sound: "Ы")
                } label: { KeyWithText(text: "Y") }
                
                Button {
                    buttonFunction(symbol: "Z", code: "1100", sound: "З")
                } label: { KeyWithText(text: "Z") }
            }
            
            HStack(spacing: 3) {
                Button {
                    buttonFunction(symbol: "1", code: "01111", sound: "1")
                } label: { KeyWithNumber(num: 1) }
                
                Button {
                    buttonFunction(symbol: "2", code: "00111", sound: "2")
                } label: { KeyWithNumber(num: 2) }
                
                Button {
                    buttonFunction(symbol: "3", code: "00011", sound: "3")
                } label: { KeyWithNumber(num: 3) }
                
                Button {
                    buttonFunction(symbol: "4", code: "00001", sound: "4")
                } label: { KeyWithNumber(num: 4) }
                
                Button {
                    buttonFunction(symbol: "5", code: "00000", sound: "5")
                } label: { KeyWithNumber(num: 5) }
                
                Button {
                    buttonFunction(symbol: "6", code: "10000", sound: "6")
                } label: { KeyWithNumber(num: 6) }
                
                Button {
                    buttonFunction(symbol: "7", code: "11000", sound: "7")
                } label: { KeyWithNumber(num: 7) }
                
                Button {
                    buttonFunction(symbol: "8", code: "11100", sound: "8")
                } label: { KeyWithNumber(num: 8) }
                
                Button {
                    buttonFunction(symbol: "9", code: "11110", sound: "9")
                } label: { KeyWithNumber(num: 9) }
                
                Button {
                    buttonFunction(symbol: "0", code: "11111", sound: "0")
                } label: { KeyWithNumber(num: 0) }
            }
            
            HStack(spacing: 4) {
                Button {
                    buttonFunction(symbol: ".", code: "010101", sound: "Dot")
                } label: { KeyWithText(text: ".") }
                
                Button {
                    buttonFunction(symbol: ",", code: "110011", sound: ",")
                } label: { KeyWithText(text: ",") }
                
                Button {
                    buttonFunction(symbol: "?", code: "001100", sound: "Question")
                } label: { KeyWithText(text: "?") }
                
                Button {
                    buttonFunction(symbol: "!", code: "101011", sound: "!")
                } label: { KeyWithText(text: "!") }
                
                Button {
                    buttonFunction(symbol: ";", code: "101010", sound: ";")
                } label: { KeyWithText(text: ";") }
                
                Button {
                    buttonFunction(symbol: ":", code: "111000", sound: "Colon")
                } label: { KeyWithText(text: ":") }
                
                Button {
                    buttonFunction(symbol: "&", code: "01000", sound: "&")
                } label: { KeyWithText(text: "&") }
                
                Button {
                    buttonFunction(symbol: "/", code: "10010", sound: "Slash")
                } label: { KeyWithText(text: "/") }
            }
            
            HStack(spacing: 4) {
                Button {
                    buttonFunction(symbol: "+", code: "01010", sound: "+")
                } label: { KeyWithText(text: "+") }
                
                Button {
                    buttonFunction(symbol: "-", code: "100001", sound: "-")
                } label: { KeyWithText(text: "-") }
                
                Button {
                    buttonFunction(symbol: "=", code: "10001", sound: "=")
                } label: { KeyWithText(text: "=") }
                
                Button {
                    buttonFunction(symbol: "_", code: "001101", sound: "_")
                } label: { KeyWithText(text: "_") }
                
                Button {
                    buttonFunction(symbol: "'", code: "011110", sound: "Apostrophe")
                } label: { KeyWithText(text: "'") }
                
                Button {
                    buttonFunction(symbol: "\"", code: "010010", sound: "Quotes")
                } label: { KeyWithText(text: "\"") }
                
                Button {
                    buttonFunction(symbol: "@", code: "011010", sound: "@")
                } label: { KeyWithText(text: "@") }
                
                Button {
                    buttonFunction(symbol: "$", code: "0001001", sound: "$")
                } label: { KeyWithText(text: "$") }
            }
            
            HStack (spacing: 4) {
                Button {
                    buttonFunction(symbol: "(", code: "10110", sound: "(")
                } label: { KeyWithText(text: "(") }
                
                Button {
                    buttonFunction(symbol: ")", code: "101101", sound: ")")
                } label: { KeyWithText(text: ")") }
                
                Button {
                    text = "SOS : ··· --- ···"
                    
                    SoundManager.instance.playSound(withName: "С")
                    flashlightСontrol.FlashlightPlayer(morseCode: "000")
                    
                    usleep(flashlightDelay * 1000)
                    
                    SoundManager.instance.playSound(withName: "О")
                    flashlightСontrol.FlashlightPlayer(morseCode: "111")
                    
                    usleep(flashlightDelay * 1000)
                    
                    SoundManager.instance.playSound(withName: "С")
                    flashlightСontrol.FlashlightPlayer(morseCode: "000")
                } label: { AnotherKey(text: "SOS", color: Color("OtherButtonColor")) }
            }
        }
    }
    
    func buttonFunction(symbol: String, code: String, sound: String) {
        text = "\(symbol) : \(code.replacingOccurrences(of: "0", with: "·").replacingOccurrences(of: "1", with: "-"))" // Text setting
        SoundManager.instance.playSound(withName: sound) // Sound Player
        flashlightСontrol.FlashlightPlayer(morseCode: code) // Flashlight Player
    }
}
