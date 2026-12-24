import Combine
import Foundation

@MainActor
final class AwakeSession: ObservableObject {
    enum Status: Equatable {
        case inactive
        case running(since: ContinuousClock.Instant)
        case stopping
        case failed(String)
    }

    @Published private(set) var status = Status.inactive

    private var process: Process?
    private var quitReply: (() -> Void)?

    var isActive: Bool { process != nil }

    func start(arguments: [String]) {
        guard process == nil else { return }

        let child = Process()
        child.executableURL = URL(fileURLWithPath: "/usr/bin/caffeinate")
        child.arguments = arguments
        child.terminationHandler = { [weak self] child in
            let exitStatus = child.terminationStatus
            Task { @MainActor in
                self?.finish(exitStatus: exitStatus)
            }
        }

        do {
            try child.run()
            process = child
            status = .running(since: .now)
        } catch {
            status = .failed("Could not start caffeinate: \(error.localizedDescription)")
        }
    }

    func stop() {
        guard let process, case .running = status else { return }

        status = .stopping

        if process.isRunning {
            process.terminate()
        }
    }

    func stopForQuit(then reply: @escaping () -> Void) -> Bool {
        guard isActive else { return false }

        quitReply = reply
        stop()

        return true
    }

    private func finish(exitStatus: Int32) {
        process = nil
        status =
            status == .stopping || exitStatus == 0
            ? .inactive : .failed("caffeinate exited unexpectedly (status \(exitStatus)).")

        let reply = quitReply
        quitReply = nil
        reply?()
    }
}
