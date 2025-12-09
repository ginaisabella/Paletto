//
//  SoundManager.swift
//  Paletto
//
//  Created by Gina Mahaz on 12/1/25.
//
import AVFoundation
import SwiftUI

class SoundManager {
    static let shared = SoundManager()

    private var player: AVAudioPlayer?
    
    func playSound(named name: String, fileExtension: String = "aif") {
        guard let url = Bundle.main.url(forResource: name, withExtension: fileExtension) else {
            print("Sound file \(name).\(fileExtension) not found")
            return
        }
        
        do {
            player = try AVAudioPlayer(contentsOf: url)
//            player?.prepareToPlay()
//            player?.play()
            player?.volume = 0.0 // Start silent
            player?.play()
            let rampDuration = 0.9 // seconds
            player?.setVolume(0.9, fadeDuration: rampDuration)
        } catch {
            print("Error playing sound \(name): \(error.localizedDescription)")
        }
//        player?.play()
    }
    
//    func stopSound(named name: String, fileExtension: String = "aif") {
//        guard let url = Bundle.main.url(forResource: name, withExtension: fileExtension) else {
//            print("Sound file \(name).\(fileExtension) not found")
//            return
//        }
//        
//        do {
////            player = try AVAudioPlayer(contentsOf: url)
//            player?.stop()
//        } catch {
//            print("Error playing sound \(name): \(error.localizedDescription)")
//        }
//    }
}

