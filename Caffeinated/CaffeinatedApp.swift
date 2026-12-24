import AppKit
import SwiftUI

@main
struct CaffeinatedApp: App {
    @NSApplicationDelegateAdaptor(CaffeinatedAppDelegate.self) private var appDelegate
    @State private var options = AwakeSessionOptions.loadSettings()

    var body: some Scene {
        MenuBarExtra("Caffeinated", systemImage: "cup.and.saucer") {
            AwakeSessionView(session: appDelegate.session, options: $options)
        }
        .menuBarExtraStyle(.window)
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
