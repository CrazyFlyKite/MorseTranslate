//
//  SpanishTable.swift
//  MorseTranslate
//
//  Created by Artem Karpenko on 21.07.2022.
//

import SwiftUI

struct SpanishTableView: View {
    var body: some View {
        VStack(spacing: 3) {
            HStack(spacing: 3) {
                SymbolCharacter(char: "A")
                TransactionCharacter(translation: "01")
                
                SymbolCharacter(char: "Á")
                TransactionCharacter(translation: "01101")
                
                SymbolCharacter(char: "B")
                TransactionCharacter(translation: "1000")
                
                SymbolCharacter(char: "C")
                TransactionCharacter(translation: "1010")
            }
            
            HStack(spacing: 3) {
                SymbolCharacter(char: "D")
                TransactionCharacter(translation: "100")
                
                SymbolCharacter(char: "E")
                TransactionCharacter(translation: "0")
                
                SymbolCharacter(char: "É")
                TransactionCharacter(translation: "00100")
                
                SymbolCharacter(char: "F")
                TransactionCharacter(translation: "0010")
            }
            
            HStack(spacing: 3) {
                SymbolCharacter(char: "D")
                TransactionCharacter(translation: "100")
                
                SymbolCharacter(char: "G")
                TransactionCharacter(translation: "110")
                
                SymbolCharacter(char: "H")
                TransactionCharacter(translation: "0000")
                
                SymbolCharacter(char: "I")
                TransactionCharacter(translation: "00")
            }
            
            HStack(spacing: 3) {
                SymbolCharacter(char: "J")
                TransactionCharacter(translation: "01")
                
                SymbolCharacter(char: "K")
                TransactionCharacter(translation: "101")
                
                SymbolCharacter(char: "L")
                TransactionCharacter(translation: "0100")
                
                SymbolCharacter(char: "M")
                TransactionCharacter(translation: "11")
            }
            
            HStack(spacing: 3) {
                SymbolCharacter(char: "N")
                TransactionCharacter(translation: "10")
                
                SymbolCharacter(char: "Ñ")
                TransactionCharacter(translation: "11011")
                
                SymbolCharacter(char: "O")
                TransactionCharacter(translation: "111")
                
                SymbolCharacter(char: "Ó")
                TransactionCharacter(translation: "1110")
            }
            
            HStack(spacing: 3) {
                SymbolCharacter(char: "P")
                TransactionCharacter(translation: "0110")
                
                SymbolCharacter(char: "Q")
                TransactionCharacter(translation: "1101")
                
                SymbolCharacter(char: "R")
                TransactionCharacter(translation: "010")
                
                SymbolCharacter(char: "S")
                TransactionCharacter(translation: "000")
            }
            
            HStack(spacing: 3) {
                SymbolCharacter(char: "T")
                TransactionCharacter(translation: "1")
                
                SymbolCharacter(char: "U")
                TransactionCharacter(translation: "001")
                
                SymbolCharacter(char: "Ü")
                TransactionCharacter(translation: "0011")
                
                SymbolCharacter(char: "V")
                TransactionCharacter(translation: "0001")
            }
            
            HStack(spacing: 3) {
                SymbolCharacter(char: "W")
                TransactionCharacter(translation: "011")
                
                SymbolCharacter(char: "X")
                TransactionCharacter(translation: "1001")
                
                SymbolCharacter(char: "Y")
                TransactionCharacter(translation: "1011")
                
                SymbolCharacter(char: "Z")
                TransactionCharacter(translation: "1100")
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
                
                SymbolCharacter(char: "¿")
                TransactionCharacter(translation: "00101")

                SymbolCharacter(char: "¡")
                TransactionCharacter(translation: "110001")
            }
        }
    }
}
