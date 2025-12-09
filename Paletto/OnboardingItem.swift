//
//  OnboardingItem.swift
//  Paletto
//
//  Created by Gina Mahaz on 12/8/25.
//

import Foundation
import SwiftUI

struct OnboardingItem: Identifiable {
    let id = UUID()
    let imageName: String
    let description: String
}

let onboardingData: [OnboardingItem] = [
    OnboardingItem(imageName: "paintpalette.fill", description: "Explore chord progressions through their color counterparts"),
    OnboardingItem(imageName: "music.note.square.stack.fill", description: "Enable prompt mode to experiment with color, sound, and words for more inspiration"),
    OnboardingItem(imageName: "brain.head.profile.fill", description: "Use Paletto to reflect on how sound, color, and emotions shape the way you create")
    
]

struct OnboardingPageView: View {
      let item: OnboardingItem

      var body: some View {
          VStack {
              Image(systemName: item.imageName)
                  .resizable()
                  .scaledToFit()
                  .frame(width: 90, height: 90)
                  .padding()
              Text(item.description)
                  .font(.title2)
                  .multilineTextAlignment(.center)
                  .padding()
          }
      }
  }


#Preview {
    OnboardingPageView(item: onboardingData.first!)
}
