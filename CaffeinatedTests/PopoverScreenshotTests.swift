import AppKit
import SwiftUI
import Testing

@testable import Caffeinated

struct PopoverScreenshotTests {
    private static let outputPath =
        ProcessInfo.processInfo.environment["CAFFEINATED_SCREENSHOT_DIR"]

    @Test(.enabled(if: PopoverScreenshotTests.outputPath != nil))
    @MainActor
    func exportReadmeScreenshots() throws {
        let output = URL(fileURLWithPath: try #require(Self.outputPath), isDirectory: true)
        try FileManager.default.createDirectory(at: output, withIntermediateDirectories: true)

        let now = ContinuousClock.now
        let screenshots: [(name: String, status: AwakeSession.Status, showsSettings: Bool)] = [
            ("running.png", .running(since: now - .seconds(287)), false),
            ("settings.png", .inactive, true),
        ]

        for screenshot in screenshots {
            let renderer = ImageRenderer(
                content: CaffeinatedPopoverView(
                    status: screenshot.status,
                    options: .constant(AwakeSessionOptions()),
                    selectedDrink: .constant(.cappuccino),
                    startSession: { _ in },
                    stopSession: {},
                    now: { now },
                    showsSettings: screenshot.showsSettings
                )
                .environment(\.locale, Locale(identifier: "en_US_POSIX"))
            )
            renderer.scale = 2

            let image = try #require(renderer.cgImage)
            let bitmap = NSBitmapImageRep(cgImage: image)
            let png = try #require(bitmap.representation(using: .png, properties: [:]))
            try png.write(to: output.appendingPathComponent(screenshot.name), options: .atomic)
        }
    }
}
