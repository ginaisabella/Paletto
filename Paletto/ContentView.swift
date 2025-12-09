//
//  ContentView.swift
//  Paletto
//
//  Created by Gina Mahaz on 11/24/25.
//

import SwiftUI
import AVFoundation
import TipKit

struct ContentView: View {
@State private var currentColor: Color = .white
@State private var accessibilityOn: Bool = false
@State private var WordRandomizer = ""
@State private var randomizerEnabled: Bool = false
@State private var player: AVAudioPlayer?
//@State var hasSeenWelcome: Bool = true
    
    let popoverTipView = MenuPopoverTipView()
@State private var tipKit = MenuPopoverTipView()
    let rows = 7
    let columns = 4
    let colors: [Color] = [
        .bloodRed, .mediumRed, .salmon, .lightRose, .tangerineOrange, .trueOrange, .lightOrange, .sand, .lemonYellow, .brightYellow, .butterYellow, .pastelYellow, .limeGreen, .seafoamGreen, .lightGreen, .pastelGreen, .tealBlue, .oceanBlue, .lightTurquoise, .pastelBlue, .darkBlue, .trueBlue, .lightBlue, .periwinkle, .brightPurple, .violet, .lightPurple, .pastelPink
    ]
    let sounds: [String] = [
        "a_Maj", "a_Min", "a_Aug", "a_Dim",
        "b_Maj", "b_Min", "b_Aug", "b_Dim",
        "c_Maj", "c_Min", "c_Aug", "c_Dim",
        "d_Maj", "d_Min", "d_Aug", "d_Dim",
        "e_Maj", "e_Min", "e_Aug", "e_Dim",
        "f_Maj", "f_Min", "f_Aug", "f_Dim",
        "g_Maj", "g_Min", "g_Aug", "g_Dim",
    ]
    
    let key: [String] = [
        "A maj", "A min", "A aug", "A (dim)",
        "B maj", "B min", "B aug", "B (dim)",
        "C maj", "C min", "C aug", "C (dim)",
        "D maj", "D min", "D aug", "D (dim)",
        "E maj", "E min", "E aug", "E (dim)",
        "F maj", "F min", "F aug", "F (dim)",
        "G maj", "G min", "G aug", "G (dim)",
    ]
    
    @State var displayedKey: String = ""
    
    let accessibilityLabels: [String] = [
        "blood red", "medium red", "salmon", "light rose", "tangerine orange", "true orange", "light orange", "sand", "lemon yellow", "bright yellow", "butter yellow", "pastel yellow", "lime green", "seafoam green", "light green", "pastel green", "teal blue", "ocean blue", "light turquoise", "pastel blue", "dark blue", "true blue", "light blue", "periwinkle", "bright purple", "violet", "light purple", "pastel pink"
    ]
    var allWords =
    [
        "Serenity", "Nostalgia", "Euphoria", "Melancholy", "Wonder", "Dread", "Bliss", "Longing", "Awe", "Comfort", "Tension", "Delight", "Sorrow", "Exhilaration", "Tranquility", "Hope", "Despair", "Curiosity", "Gratitude", "Fear", "Warmth", "Loneliness", "Joy", "Anticipation", "Contentment", "Restlessness", "Amazement", "Heartache", "Relief", "Yearning", "Shock", "Compassion", "Regret", "Optimism", "Peacefulness", "Irritation", "Shame", "Pride", "Love", "Confidence", "Giddiness", "Bitterness", "Envy", "Tenderness", "Serendipity", "Unease", "Hopelessness", "Calm", "Rage", "Sympathy", "Bewilderment", "Embarrassment", "Trust"

    ]
    
    var body: some View {
        
        ZStack {
            Color(UIColor.systemBackground)
                .ignoresSafeArea()
            VStack {
        
                HStack {
                    ZStack {
                        MorphingCircle()
                            .frame(width: 120, height: 120)
                            .opacity(0.5)
//                            .glassEffect(.clear)
//                            .glassEffectTransition(.materialize)
                            
                        MorphingCircle(morphingRange: 55, color: currentColor)
                            .frame(width: 120, height: 120)
                            .opacity(0.55)
//                            .glassEffect(.clear)
//                            .glassEffectTransition(.matchedGeometry)
                        Menu {
//                            Button() {
//                                WelcomePage() }
//                            label: {
//                                Text("Developer reset welcome")
//                                if randomizerEnabled {
//                                  Image(systemName: "checkmark")
//                                }
//                              }
                            Button() { randomizerEnabled.toggle() }
                            label: {
                                Text("Enable prompt mode")
                                if randomizerEnabled {
                                  Image(systemName: "checkmark")
                                }
                              }
                            Button() { accessibilityOn.toggle() } label: {
                                Text("Enable accessibility labels")
                                if accessibilityOn {
                                  Image(systemName: "checkmark")
                                }
                              }
                            
                                } label: {
                                    Label("", systemImage: "line.horizontal.3")
                                        .foregroundStyle(Color.darkLightModeText)
                                        .font(.largeTitle)
                                        .popoverTip(tipKit, arrowEdge: .top)
                                }
                        
                                .padding(.all, 12)
                                .padding(.trailing, -7)
                                .glassEffect(.regular.interactive(), in: Capsule())
                        .offset(x: -150, y: -50)
                        
                        
                   
                        
                        VStack {
                            Text("\(displayedKey)")
                                .font(Font.custom("Silom", size: 30))
                                .foregroundColor(Color.white)
                                .shadow(radius: 7)
                    if randomizerEnabled {
                        Text(WordRandomizer)
                            .font(Font.custom("Silom", size: 25))
                            .foregroundColor(.white)
                            Button(action: {
                                WordRandomizer = allWords.randomElement() ?? "No Words"
                            }) {
                                Image(systemName: "arrow.trianglehead.2.clockwise")
                                    .font(Font.custom("Silom", size: 20))
                                    .foregroundColor(.white)
                                    .padding(.bottom, -20)
                            }
                            }
                        }
                    }
                }
// Developer Reset Toggle for welcome page troubleshooting
//                Toggle("Developer Reset", isOn: $hasSeenWelcome)
                Spacer()
                Grid(horizontalSpacing: 3, verticalSpacing: 3) {
                    ForEach(0..<rows, id: \.self) { row in
                        GridRow {
                            ForEach(0..<columns, id: \.self) { column in
                                
                                let index = (row * columns + column) % colors.count
                                let color = colors[index]
                                let soundName = sounds[index]
                                let accessibilityLabel = accessibilityLabels[index]
                                let selectedKey = key[index]
                                
                                Button {
                                    currentColor = colors[index]
//                                    SoundManager.shared.stopSound(named: soundName)
                                    SoundManager.shared.playSound(named: soundName)
                                    displayedKey = selectedKey
                                }
                                   label: {
                                    if accessibilityOn {
                                        Text("\(accessibilityLabel)")
                                            .frame(width: 85, height: 85)
                                            .background(color)
                                            .foregroundColor(.black)
                                    } else {
                                        Text("")
                                            .frame(width: 85, height: 85)
                                            .background(color)
                                            .foregroundColor(.white)
                                    }
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }
                }
                        .padding(16)
            }
        }
        .navigationBarBackButtonHidden(true)
    }
}

#Preview {
    ContentView()
        .task {
            try? Tips.resetDatastore()
            
            try? Tips.configure([
                .displayFrequency(.immediate),
                .datastoreLocation(.applicationDefault)
                
            ])
        }
}
