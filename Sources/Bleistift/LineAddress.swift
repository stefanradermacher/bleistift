// Copyright 2026 Stefan Radermacher
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//     http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.

import AppKit

/// Shows a line other apps ask for, with an address such as
/// `bleistift://open?file=/Texte/buch.tex&line=24`. Leser uses it to go from a PDF to the line
/// of the LaTeX source it was made from.
///
/// The address never opens a file: an address gives the sandbox no access to it, and a link
/// on a web page should not open files either. The other app opens the file as usual and sends
/// the address along; the line is shown in the document that is open or just being opened.
struct LineAddress: Equatable {
    static let scheme = "bleistift"

    let path: String
    let line: Int

    init?(_ url: URL) {
        guard url.scheme?.lowercased() == Self.scheme, url.host()?.lowercased() == "open",
              let items = URLComponents(url: url, resolvingAgainstBaseURL: false)?.queryItems,
              let path = items.first(where: { $0.name == "file" })?.value, path.hasPrefix("/"),
              let line = items.first(where: { $0.name == "line" })?.value.flatMap(Int.init), line > 0
        else { return nil }
        self.path = path
        self.line = line
    }

    // MARK: - Receiving

    /// Lines for documents that are not open yet, for a moment.
    private static var pending: [String: (line: Int, date: Date)] = [:]
    private static let receiver = Receiver()

    static func install() {
        // Around launching, as AppKit sets its own receiver in between.
        for name in [NSApplication.willFinishLaunchingNotification, NSApplication.didFinishLaunchingNotification] {
            NotificationCenter.default.addObserver(receiver, selector: #selector(Receiver.register), name: name, object: nil)
        }
    }

    private func show() {
        let key = Self.key(path)
        let document = NSDocumentController.shared.documents.first { $0.fileURL.map { Self.key($0.path) } == key }
        if let document = document as? TextDocument, document.editor != nil {
            Self.show(line, in: document)
        } else {
            Self.pending[key] = (line, .now)
        }
    }

    /// Called when a document has been opened.
    static func showPendingLine(in document: NSDocument?) {
        pending = pending.filter { Date.now.timeIntervalSince($0.value.date) < 10 }
        guard let document = document as? TextDocument, let url = document.fileURL,
              let line = pending.removeValue(forKey: key(url.path))?.line
        else { return }
        show(line, in: document)
    }

    private static func show(_ line: Int, in document: TextDocument) {
        document.showWindows()
        document.windowControllers.first?.window?.makeKeyAndOrderFront(nil)
        // After the window has its size and the stored view state of the file.
        DispatchQueue.main.async { document.editor?.search.goTo(String(line)) }
    }

    /// The same for every way to write the path of a file.
    private static func key(_ path: String) -> String {
        URL(fileURLWithPath: path).resolvingSymlinksInPath().path.precomposedStringWithCanonicalMapping.lowercased()
    }

    private final class Receiver: NSObject {
        @objc func register() {
            NSAppleEventManager.shared().setEventHandler(
                self, andSelector: #selector(receive(_:reply:)),
                forEventClass: AEEventClass(kInternetEventClass), andEventID: AEEventID(kAEGetURL))
        }

        @objc func receive(_ event: NSAppleEventDescriptor, reply: NSAppleEventDescriptor) {
            guard let address = event.paramDescriptor(forKeyword: keyDirectObject)?.stringValue else { return }
            URL(string: address).flatMap(LineAddress.init)?.show()
        }
    }
}
