//
//  UkranianKeyboardView.swift
//  MorseTranslate
//
//  Created by Artem Karpenko on 10.06.2022.
//

import SwiftUI

struct UkranianKeyboardView: View {
    
    @State private var text: String = "? : ?"
    @ObservedObject var flashlightСontrol = FlashlightController()
    
    var body: some View {
        VStack(spacing: 6) {
            Text(text) // Text (? : ?)
                .bold()
                .font(.largeTitle)
            
            HStack(spacing: 7) { // А Б В Г Д Е Є
                Button {
                    buttonFunction(symbol: "А", code: "01", sound: "А")
                } label: { KeyWithText(text: "А") }
                
                Button {
                    buttonFunction(symbol: "Б", code: "1000", sound: "Б")
                } label: { KeyWithText(text: "Б") }
                
                Button {
                    buttonFunction(symbol: "В", code: "011", sound: "В")
                } label: { KeyWithText(text: "В") }
                
                Button {
                    buttonFunction(symbol: "Г", code: "110", sound: "Г")
                } label: { KeyWithText(text: "Г") }
                
                Button {
                    buttonFunction(symbol: "Д", code: "100", sound: "Д")
                } label: { KeyWithText(text: "Д") }
                
                Button {
                    buttonFunction(symbol: "Е", code: "0", sound: "Е")
                } label: { KeyWithText(text: "Е") }
                
                Button {
                    buttonFunction(symbol: "Є", code: "00100", sound: "Э")
                } label: { KeyWithText(text: "Є") }
            }
            
            HStack(spacing: 7) { // Ж З И І Ї Й К
                Button {
                    buttonFunction(symbol: "Ж", code: "0001", sound: "Ж")
                } label: { KeyWithText(text: "Ж") }
                
                Button {
                    buttonFunction(symbol: "З", code: "1100", sound: "З")
                } label: { KeyWithText(text: "З") }
                
                Button {
                    buttonFunction(symbol: "И", code: "1011", sound: "Ы")
                } label: { KeyWithText(text: "И") }
                
                Button {
                    buttonFunction(symbol: "І", code: "00", sound: "И")
                } label: { KeyWithText(text: "І") }
                
                Button {
                    buttonFunction(symbol: "Ї", code: "01110", sound: "Ï")
                } label: { KeyWithText(text: "Ї") }
                
                Button {
                    buttonFunction(symbol: "Й", code: "0111", sound: "Й")
                } label: { KeyWithText(text: "Й") }
                
                Button {
                    buttonFunction(symbol: "К", code: "101", sound: "К")
                } label: { KeyWithText(text: "К") }
            }
            
            HStack(spacing: 7) { // Л И Н О П Р С
                Button {
                    buttonFunction(symbol: "Л", code: "0100", sound: "Л")
                } label: { KeyWithText(text: "Л") }
                
                Button {
                    buttonFunction(symbol: "М", code: "11", sound: "М")
                } label: { KeyWithText(text: "М") }
                
                Button {
                    buttonFunction(symbol: "Н", code: "10", sound: "Н")
                } label: { KeyWithText(text: "Н") }
                
                Button {
                    buttonFunction(symbol: "О", code: "111", sound: "О")
                } label: { KeyWithText(text: "О") }
                
                Button {
                    buttonFunction(symbol: "П", code: "0110", sound: "П")
                } label: { KeyWithText(text: "П") }
                
                Button {
                    buttonFunction(symbol: "Р", code: "010", sound: "Р")
                } label: { KeyWithText(text: "Р") }
                
                Button {
                    buttonFunction(symbol: "С", code: "000", sound: "С")
                } label: { KeyWithText(text: "С") }
            }
            
            HStack(spacing: 7) { // Т У Ф Х Ц Ч Ш
                Button {
                    buttonFunction(symbol: "Т", code: "1", sound: "Т")
                } label: { KeyWithText(text: "Т") }
                
                Button {
                    buttonFunction(symbol: "У", code: "001", sound: "У")
                } label: { KeyWithText(text: "У") }
                
                Button {
                    buttonFunction(symbol: "Ф", code: "0010", sound: "Ф")
                } label: { KeyWithText(text: "Ф") }
                
                Button {
                    buttonFunction(symbol: "Х", code: "0000", sound: "Х")
                } label: { KeyWithText(text: "Х") }
                
                Button {
                    buttonFunction(symbol: "Ц", code: "1010", sound: "Ц")
                } label: { KeyWithText(text: "Ц") }
                
                Button {
                    buttonFunction(symbol: "Ч", code: "1110", sound: "Ч")
                } label: { KeyWithText(text: "Ч") }
                
                Button {
                    buttonFunction(symbol: "Ш", code: "1111", sound: "Ш")
                } label: { KeyWithText(text: "Ш") }
            }
            
            HStack(spacing: 7) { // Щ Ь Ю Я
                Button {
                    buttonFunction(symbol: "Щ", code: "1101", sound: "Щ")
                } label: { KeyWithText(text: "Щ") }
                
                Button {
                    buttonFunction(symbol: "Ь", code: "1001", sound: "Ь")
                } label: { KeyWithText(text: "Ь") }
                
                Button {
                    buttonFunction(symbol: "Ю", code: "0011", sound: "Ю")
                } label: { KeyWithText(text: "Ю") }
                
                Button { //
                    buttonFunction(symbol: "Я", code: "0101", sound: "Я")
                } label: { KeyWithText(text: "Я") }
            }
            
            HStack(spacing: 3) { // 1 2 3 4 5 6 7 8 9 0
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
            
            HStack(spacing: 4) { // . , ? ! ; : & /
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
            
            HStack(spacing: 4) { // + - = _ ' " @ $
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
            
            HStack (spacing: 4) { // ( ) SOS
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
