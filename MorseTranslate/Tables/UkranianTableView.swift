//
//  UlranianTableView.swift
//  MorseTranslate
//
//  Created by Artem Karpenko on 21.07.2022.
//

import SwiftUI

struct UkranianTableView: View {
    var body: some View {
        VStack(spacing: 3) {
            HStack(spacing: 3) {
                SymbolCharacter(char: "А")
                TransactionCharacter(translation: "01")
                
                SymbolCharacter(char: "Б")
                TransactionCharacter(translation: "1000")
                
                SymbolCharacter(char: "В")
                TransactionCharacter(translation: "011")
                
                SymbolCharacter(char: "Г")
                TransactionCharacter(translation: "110")
            }
            
            HStack(spacing: 3) {
                SymbolCharacter(char: "Д")
                TransactionCharacter(translation: "100")
                
                SymbolCharacter(char: "Е")
                TransactionCharacter(translation: "0")
                
                SymbolCharacter(char: "Є")
                TransactionCharacter(translation: "00100")
                
                SymbolCharacter(char: "Ж")
                TransactionCharacter(translation: "0001")
            }
            
            HStack(spacing: 3) {
                SymbolCharacter(char: "З")
                TransactionCharacter(translation: "1100")
                
                SymbolCharacter(char: "И")
                TransactionCharacter(translation: "1011")
                
                SymbolCharacter(char: "І")
                TransactionCharacter(translation: "00")
                
                SymbolCharacter(char: "Ї")
                TransactionCharacter(translation: "01110")
            }
            
            HStack(spacing: 3) {
                SymbolCharacter(char: "Й")
                TransactionCharacter(translation: "0111")
                
                SymbolCharacter(char: "К")
                TransactionCharacter(translation: "101")
                
                SymbolCharacter(char: "Л")
                TransactionCharacter(translation: "0100")
                
                SymbolCharacter(char: "М")
                TransactionCharacter(translation: "11")
            }
            
            HStack(spacing: 3) {
                SymbolCharacter(char: "Н")
                TransactionCharacter(translation: "10")
                
                SymbolCharacter(char: "О")
                TransactionCharacter(translation: "111")
                
                SymbolCharacter(char: "П")
                TransactionCharacter(translation: "0110")
                
                SymbolCharacter(char: "Р")
                TransactionCharacter(translation: "010")
            }
            
            HStack(spacing: 3) {
                SymbolCharacter(char: "С")
                TransactionCharacter(translation: "000")
                
                SymbolCharacter(char: "Т")
                TransactionCharacter(translation: "1")
                
                SymbolCharacter(char: "У")
                TransactionCharacter(translation: "001")
                
                SymbolCharacter(char: "Ф")
                TransactionCharacter(translation: "0010")
            }
            
            HStack(spacing: 3) {
                SymbolCharacter(char: "Х")
                TransactionCharacter(translation: "0000")
                
                SymbolCharacter(char: "Ц")
                TransactionCharacter(translation: "1010")
                
                SymbolCharacter(char: "Ч")
                TransactionCharacter(translation: "1110")
                
                SymbolCharacter(char: "Ш")
                TransactionCharacter(translation: "1111")
            }
            
            HStack(spacing: 3) {
                SymbolCharacter(char: "Щ")
                TransactionCharacter(translation: "1101")
                
                SymbolCharacter(char: "Ь")
                TransactionCharacter(translation: "1001")
                
                SymbolCharacter(char: "Ю")
                TransactionCharacter(translation: "0011")
                
                SymbolCharacter(char: "Я")
                TransactionCharacter(translation: "0101")
            }
        }
        
        VStack(spacing: 3) {
            HStack(spacing: 3) {
                SymbolCharacter(char: "1")
                TransactionCharacter(translation: "01111")
                
                SymbolCharacter(char: "2")
                TransactionCharacter(translation: "00111")
                
                SymbolCharacter(char: "3")
                TransactionCharacter(translation: "00011")
                
                SymbolCharacter(char: "4")
                TransactionCharacter(translation: "00001")
            }
            
            HStack(spacing: 3) {
                SymbolCharacter(char: "5")
                TransactionCharacter(translation: "00000")
                
                SymbolCharacter(char: "6")
                TransactionCharacter(translation: "10000")
                
                SymbolCharacter(char: "7")
                TransactionCharacter(translation: "11000")
                
                SymbolCharacter(char: "8")
                TransactionCharacter(translation: "11100")
            }
            
            HStack(spacing: 3) {
                SymbolCharacter(char: "9")
                TransactionCharacter(translation: "11110")
                
                SymbolCharacter(char: "0")
                TransactionCharacter(translation: "11111")
            }
        }
        
        VStack(spacing: 3) {
            HStack(spacing: 3) {
                SymbolCharacter(char: ".")
                TransactionCharacter(translation: "010101")
                
                SymbolCharacter(char: ",")
                TransactionCharacter(translation: "110011")
                
                SymbolCharacter(char: "?")
                TransactionCharacter(translation: "001100")
                
                SymbolCharacter(char: "!")
                TransactionCharacter(translation: "101011")
            }
            
            HStack(spacing: 3) {
                SymbolCharacter(char: ";")
                TransactionCharacter(translation: "101010")
                
                SymbolCharacter(char: ":")
                TransactionCharacter(translation: "111000")
                
                SymbolCharacter(char: "'")
                TransactionCharacter(translation: "011110")
                
                SymbolCharacter(char: "\"")
                TransactionCharacter(translation: "010010")
            }
            
            HStack(spacing: 3) {
                SymbolCharacter(char: "+")
                TransactionCharacter(translation: "01010")
                
                SymbolCharacter(char: "-")
                TransactionCharacter(translation: "100001")
                
                SymbolCharacter(char: "_")
                TransactionCharacter(translation: "001101")
                
                SymbolCharacter(char: "=")
                TransactionCharacter(translation: "10001")
            }
            
            HStack(spacing: 3) {
                SymbolCharacter(char: "(")
                TransactionCharacter(translation: "10110")
                
                SymbolCharacter(char: ")")
                TransactionCharacter(translation: "101101")
                
                SymbolCharacter(char: "/")
                TransactionCharacter(translation: "10010")
                
                SymbolCharacter(char: "&")
                TransactionCharacter(translation: "01000")
            }
            
            HStack(spacing: 3) {
                SymbolCharacter(char: "$")
                TransactionCharacter(translation: "0001001")
                
                SymbolCharacter(char: "@")
                TransactionCharacter(translation: "01101")
            }
        }
    }
}
