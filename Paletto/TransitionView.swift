//
//  Transition.swift
//  Paletto
//
//  Created by Gina Mahaz on 12/5/25.
//

import SwiftUI

struct TransitionView: View {
@State private var currentPage = 0
    var body: some View {
        VStack {
            Text("paletto")
                .padding()
                .font(Font.custom("Helvetica", size: 25))
                .foregroundStyle(Color.white)
            //                    .glassEffect(.clear)
            Spacer()
            Text("play music with color")
                .font(Font.custom("Silom", size: 25))
                .bold()
                .foregroundColor(.white)
                .padding(20)
            TabView(selection: $currentPage) {
                                ForEach(onboardingData.indices, id: \.self) { index in
                                    OnboardingPageView(item: onboardingData[index])
                                        .tag(index)
                                }
                            }
                            .tabViewStyle(.page(indexDisplayMode: .always)) // For page indicators

                            if currentPage == onboardingData.count - 1 {
                                Button("Get Started") {
//                                    hasCompletedOnboarding = true
                                }
                                .buttonStyle(.borderedProminent)
                                .padding()
                            }

        }
    }
}

#Preview {
    TransitionView()
}
