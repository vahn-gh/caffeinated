import AppKit
import SwiftUI

@main
struct CaffeinatedApp: App {
    @NSApplicationDelegateAdaptor(CaffeinatedAppDelegate.self) private var appDelegate
    @State private var options = AwakeSessionOptions.loadSettings()

    var body: some Scene {
        MenuBarExtra("Caffeinated", systemImage: "cup.and.saucer") {
            LiveCaffeinatedPopover(session: appDelegate.session, options: $options)
        }
        .menuBarExtraStyle(.window)
    }
}

private struct LiveCaffeinatedPopover: View {
    @ObservedObject var session: AwakeSession
    @Binding var options: AwakeSessionOptions
    @AppStorage("selectedDrink") private var selectedDrink: Drink = .cappuccino

    var body: some View {
        CaffeinatedPopoverView(
            status: session.status,
            options: $options,
            selectedDrink: $selectedDrink,
            startSession: session.start,
            stopSession: session.stop
        )
    }
}

@MainActor
final class CaffeinatedAppDelegate: NSObject, NSApplicationDelegate {
    let session = AwakeSession()

    func applicationShouldTerminate(_ sender: NSApplication) -> NSApplication.TerminateReply {
        let isStopping = session.stopForQuit {
            sender.reply(toApplicationShouldTerminate: true)
        }

        return isStopping ? .terminateLater : .terminateNow
    }
}
