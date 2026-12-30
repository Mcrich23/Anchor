import SwiftUI
@preconcurrency import DeclaredAgeRange
import SwiftData

@main
struct MyApp: App {
    @State private var startedAgeCheck = false
    @ObservedObject private var userResponseController = UserResponseController()
    @Environment(\.scenePhase) var scenePhase
    
    var body: some Scene {
        WindowGroup {
            OrientationObservationContainerView()
                .checkDeclaredAge(started: $startedAgeCheck)
                .fontDesign(.rounded)
                .modelContainer(for: [MedicationLog.self, MedicationLogMed.self, Medication.self], isAutosaveEnabled: true)
                .environment(\.userInterfaceIdiom, UIDevice.current.userInterfaceIdiom)
                .environmentObject(userResponseController)
                .onChange(of: scenePhase) { _, newValue in
                    Task {
                        switch newValue {
                        case .active:
                            await userResponseController.appEnteredForeground()
                        case .background:
                            await userResponseController.appEnteredBackground()
                        default: break
                        }
                    }
                }
        }
    }
}

struct OrientationObservationContainerView: View {
    @State private var orientation = UIDevice.current.orientation
    @State private var previousOrientation: UIDeviceOrientation = UIDevice.current.orientation
    
    var nonFlatOrientation: UIDeviceOrientation {
        self.orientation.isFlat ? self.previousOrientation : self.orientation
    }
    
    var body: some View {
        ContentView()
        .environment(\.orientation, orientation)
        .environment(\.nonFlatOrientation, nonFlatOrientation)
        .onRotate { orientation in
            self.orientation = orientation
        }
        .onChange(of: orientation, initial: true, { oldValue, newValue in
            self.previousOrientation = oldValue
        })
    }
}

extension EnvironmentValues {
    // Cannot set dynamic default because `UIDevice.current` is MainActor only
    @Entry var userInterfaceIdiom: UIUserInterfaceIdiom = .pad
}

private extension View {
    @ViewBuilder
    func checkDeclaredAge(started: Binding<Bool>) -> some View {
        if #available(iOS 26.4, *) {
            modifier(DeclaredAgeCheck(started: started))
        } else {
            self
        }
    }
}

@available(iOS 26.4, *)
private struct DeclaredAgeCheck: ViewModifier {
    @Environment(\.requestAgeRange) private var requestAgeRange
    @Binding var started: Bool

    private nonisolated static func requiresAgeRange() async throws -> Bool {
        try await AgeRangeService.shared.requiredRegulatoryFeatures.contains(.declaredAgeRangeRequired)
    }

    func body(content: Content) -> some View {
        content.task {
            guard !started else { return }
            started = true
            do {
                guard try await Self.requiresAgeRange() else {
                    #if DEBUG
                    print("[AgeRange] Request not required")
                    #endif
                    return
                }
                _ = try await requestAgeRange(ageGates: 13, 16, 18)
                #if DEBUG
                print("[AgeRange] Request completed")
                #endif
            } catch {
                #if DEBUG
                let failure = error as NSError
                print("[AgeRange] Check failed: \(failure.domain) (\(failure.code))")
                #endif
            }
        }
    }
}
