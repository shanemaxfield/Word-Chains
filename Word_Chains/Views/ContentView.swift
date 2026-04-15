import SwiftUI

struct ContentView: View {
    @StateObject var freeRoamState = GameState()
    @State private var onboardingStep: Int = 0

    var body: some View {
        ZStack {
            NavigationView {
                PuzzleOfTheDayView()
                    .environmentObject(freeRoamState)
                    .navigationBarHidden(true)
            }
            .navigationViewStyle(.stack)
        }
        .overlay(
            OnboardingOverlay(
                isShowing: $freeRoamState.showOnboarding,
                currentStep: $onboardingStep,
                steps: OnboardingData.tutorialSteps,
                onComplete: {
                    freeRoamState.completeOnboarding()
                }
            )
        )
        .onAppear {
            WordDataManager.shared.loadData()
            freeRoamState.checkAndShowOnboarding()
        }
    }
}


