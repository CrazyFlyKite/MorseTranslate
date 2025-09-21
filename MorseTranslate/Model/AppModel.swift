//
//  AppModel.swift
//  MorseTranslate
//
//  Created by Artem Karpenko on 12.05.2022.
//

import AVFoundation
import AVKit
import SwiftUI

enum Language: String, CaseIterable {
    case english = "🇺🇸"
    case spanish = "🇪🇸"
    case russian = "🇷🇺"
    case ukrainian = "🇺🇦"
}

enum TableLanguage: String, CaseIterable {
    case english = "🇺🇸"
    case spanish = "🇪🇸"
    case russian = "🇷🇺"
    case ukrainian = "🇺🇦"
}

let flashlightDelay: UInt32 = 500

let translationsList: [String: String] = [" ": " / ", "A" : "·-", "B": "-···", "C": "-·-·", "D": "-··", "E": "·", "F": "··-·", "G": "--·", "H": "····", "I": "··", "J": "·---", "K": "-·-", "L": "·-··", "M": "--", "N": "-·", "O": "---", "P": "·--·", "Q": "--·-", "R": "·-·", "S": "···", "T": "-", "U": "··-", "V": "···-", "W": "·--", "X": "-··-", "Y": "-·--", "Z": "--··", "1": "·----", "2": "··---", "3": "···--", "4": "····-", "5": "·····", "6": "-····", "7": "--···", "8": "---··", "9": "----·", "0": "-----", ".": "·-·-·-", ",": "--··--", "?": "··--··", "¿": "··-·-", "!": "-·-·--", "¡": "--···-", "'": "·----·", "\"": "·-··-·", ":": "---···", ";": "-·-·-·", "=": "-···-", "+": "·-·-·", "-": "-····-", "_": "··--·-", "&": "·-···", "/": "-··-·", "$": "···-··-", "@": "·--·-·", "(": "-·--·", ")": "-·--·-", "А": "·-", "Б": "-···", "В": "·--", "Г": "--·", "Д": "-··", "Е": "·", "Ё": "·", "Ж": "···-", "З": "--··", "И": "··", "Й": "·---", "К": "-·-", "Л": "·-··", "М": "--", "Н": "-·", "О": "---", "П": "·--·", "Р": "·-·", "С": "···", "Т": "-", "У": "··-", "Ф": "··-·", "Х": "····", "Ц": "-·-·", "Ч": "---·", "Ш": "----", "Щ": "--·-", "Ъ": "--·--", "Ы": "-·--", "Ь": "-··-", "Э": "··-··", "Ю": "··--", "Я": "·-·-", "Є": "··-··", "Ґ": "--·", "Ñ": "--·--", "Ç": "-·-··", "Á": "·--·-", "Ä": "·-·-", "Æ": "·-·-",  "É": "··-··", "Ó": "---·", "Ö": "---·", "Ü": "··--"]

let soundFilesNames: [String: String] = ["A": "А", "B": "Б", "C": "Ц", "D": "Д", "E": "Е", "F": "Ф", "G": "Г", "H": "Х", "I": "И", "J": "Й", "K": "К", "L": "Л", "M": "М", "N": "Н", "O": "О", "P": "П", "Q": "Щ", "R": "Р", "S": "С", "T": "Т", "U": "У", "V": "Ж", "W": "В", "X": "Ь", "Y": "Ы", "Z": "З", "1": "1", "2": "2", "3": "3", "4": "4", "5": "5", "6": "6", "7": "7", "8": "8", "9": "9", "0": "0", ".": "Dot", ",": ",", ";": ";", ":": "Colon", "'": "Apostrophe", "\"": "Quotes", "!": "!", "¡": "¡", "?": "Question", "¿": "¿", "/": "Slash", "-": "-", "_": "_", "+": "+", "=": "=", "&": "&", "$": "$", "@": "@", "(": "(", ")": ")", "А": "А", "Б": "Б", "В": "В", "Д": "Д", "Е": "Е", "Ё": "Е", "Ж": "Ж", "З": "З", "И": "И", "К": "К", "Л": "Л", "М": "М", "Н": "Н", "О": "О", "П": "П", "Р": "Р", "С": "С", "Т": "Т", "У": "У", "Ф": "Ф", "Х": "Х", "Ц": "Ц", "Ч": "Ч", "Ш": "Ш", "Щ": "Щ", "Ъ": "Ъ", "Ы": "Ы", "Ь": "Ь", "Э": "Э", "Ю": "Ю", "Я": "Я", "Є": "Э", "Ґ": "Г", "Ç": "Ç", "Ñ": "Ъ", "Á": "Á", "Ä": "Ä", "Æ": "Ä", "É": "É", "Ó": "Ó", "Ö": "Ö", "Ü": "Ю"]


class SoundManager: ObservableObject {
    
    static let instance = SoundManager() // Create Object
    
    var player: AVAudioPlayer? // Player
    
    func playSound(withName name: String) { // Audio Player
        guard let URL = Bundle.main.url(forResource: name, withExtension: ".wav") else { return } // Load file
        
        do {
            player = try AVAudioPlayer(contentsOf: URL) // Load sound
            player?.volume = 0.5 // Set volume
            player?.play() // Play
        } catch let errorName {
            print("Error! This sound could no be playing! Error: \(errorName.localizedDescription)") // Error
        }
    }
}

func Flashlight(isOn: Bool) { // Connect and use flashlight
    guard let device = AVCaptureDevice.default(for: .video) else { return } // Device
    
    if device.hasTorch {
        do {
            try device.lockForConfiguration()
            if isOn {
                device.torchMode = .on
            } else {
                device.torchMode = .off
            }
        } catch {
            print("Flashlight couldn't be used now!") // Error
        }
    } else {
        print("The device doesn't has a flashlight!")
    }
}

func ShortSignal() {
    Flashlight(isOn: true)
    usleep(100000)
    Flashlight(isOn: false)
}

func LongSignal() {
    Flashlight(isOn: true)
    usleep(400000)
    Flashlight(isOn: false)
}

class FlashlightController: ObservableObject {
    
    @Published var isActive = true;
    
    func FlashlightPlayer(morseCode: String) {
        for signal in morseCode {
            if signal == "0" {
                ShortSignal()
            }
            else if signal == "1" {
                LongSignal()
            }
            
            usleep(90 * 1000)
        }
    }
}
