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
import SwiftUI

/// Shows a line of a LaTeX source in the PDF made from it, in the PDF viewer chosen in the
/// settings. The document has to be typeset with SyncTeX.
///
/// The sandbox lets Bleistift read only the files that were opened. So the first time, the user
/// is asked for the folder of the project; it is remembered and covers everything in it, so a
/// folder with all projects needs to be chosen only once. Leser does the same for its way back.
@Observable
final class PDFJump {
    static let shared = PDFJump()
    static let foldersKey = "sourceFolders"

    /// The folders the user has given access to: security-scoped bookmarks by path.
    private(set) var folders: [String: Data]
    /// Folders in use, kept accessible until Bleistift quits.
    @ObservationIgnored private var opened: [String: URL] = [:]
    /// The SyncTeX file read last, read again once it has changed.
    @ObservationIgnored private var loaded: (url: URL, date: Date, contents: SyncTeX)?

    init() {
        folders = UserDefaults.standard.dictionary(forKey: Self.foldersKey) as? [String: Data] ?? [:]
    }

    // MARK: - Showing the PDF

    /// Shows where a line of a source file ended up.
    func show(line: Int, of source: URL, in window: NSWindow?) {
        for path in folders.keys where Self.contains(path, source) && opened[path] == nil { open(path) }
        if let (pdf, contents, tags) = find(source) {
            return PDFViewer.current.show(pdf, at: contents.place(ofLine: line, inInputs: tags)) { [weak self] message in
                self?.alert(message, "", in: window)
            }
        }
        guard folders.keys.contains(where: { Self.contains($0, source) }) else {
            return askForFolder(of: source, in: window) { [weak self] in self?.show(line: line, of: source, in: window) }
        }
        let alert = NSAlert()
        alert.messageText = String(localized: "Zu „\(source.lastPathComponent)“ wurde kein PDF gefunden.")
        alert.informativeText = String(localized: "Übersetze das Dokument mit der Option „-synctex=1“. Liegt das PDF außerhalb des freigegebenen Ordners, wähle einen Ordner darüber.")
        alert.addButton(withTitle: String(localized: "OK"))
        alert.addButton(withTitle: String(localized: "Ordner wählen …"))
        present(alert, in: window) { [weak self] response in
            guard response == .alertSecondButtonReturn else { return }
            self?.askForFolder(of: source, in: window) { self?.show(line: line, of: source, in: window) }
        }
    }

    /// The PDF typeset last whose SyncTeX file names the source: in its folder, in one of up to
    /// four above it, or in a folder directly inside one of these.
    private func find(_ source: URL) -> (pdf: URL, contents: SyncTeX, tags: Set<Int>)? {
        let manager = FileManager.default
        // Not the whole home folder, and nothing above it. Inside the sandbox, the home folder
        // the system names is that of the app.
        let home = getpwuid(getuid()).map { String(cString: $0.pointee.pw_dir) } ?? "/Users"
        var candidates: Set<URL> = []
        func collect(_ folder: URL, depth: Int) {
            let contents = (try? manager.contentsOfDirectory(at: folder, includingPropertiesForKeys: [.isDirectoryKey],
                                                             options: .skipsHiddenFiles)) ?? []
            for url in contents {
                let name = url.lastPathComponent
                if name.hasSuffix(".synctex.gz") || name.hasSuffix(".synctex") {
                    candidates.insert(url)
                } else if depth > 0, (try? url.resourceValues(forKeys: [.isDirectoryKey]).isDirectory) == true {
                    collect(url, depth: depth - 1)
                }
            }
        }
        var folder = source.resolvingSymlinksInPath().deletingLastPathComponent()
        for _ in 0..<5 {
            guard folder.pathComponents.count > 2, folder.path != home else { break }
            collect(folder, depth: 1)
            folder.deleteLastPathComponent()
        }
        let dated = candidates.map { (url: $0, date: Self.modificationDate(of: $0)) }.sorted { $0.date > $1.date }
        for (file, date) in dated {
            let name = file.lastPathComponent
            let pdf = file.deletingLastPathComponent()
                .appendingPathComponent(String(name[..<name.range(of: ".synctex", options: .backwards)!.lowerBound]) + ".pdf")
            guard manager.fileExists(atPath: pdf.path), let contents = contents(of: file, date: date) else { continue }
            let tags = Self.inputs(of: contents, matching: source, beside: file)
            if !tags.isEmpty { return (pdf, contents, tags) }
        }
        return nil
    }

    private func contents(of file: URL, date: Date) -> SyncTeX? {
        if let loaded, loaded.url == file, loaded.date == date { return loaded.contents }
        guard let data = try? Data(contentsOf: file), let contents = SyncTeX(contents: data) else { return nil }
        loaded = (file, date, contents)
        return contents
    }

    private static func modificationDate(of url: URL) -> Date {
        (try? FileManager.default.attributesOfItem(atPath: url.path)[.modificationDate] as? Date) ?? .distantPast
    }

    /// The numbers under which a SyncTeX file lists a source file. TeX writes absolute paths in
    /// general, which no longer fit once the project has been moved or comes from another
    /// computer. Then the place relative to the main file counts, which is next to the PDF or, if
    /// that is in a folder of its own, above it.
    static func inputs(of contents: SyncTeX, matching source: URL, beside file: URL) -> Set<Int> {
        let wanted = key(source.path), name = key("/" + source.lastPathComponent)
        let folder = file.deletingLastPathComponent(), bases = [folder, folder.deletingLastPathComponent()]
        let root = contents.mainInput.map { URL(fileURLWithPath: $0, relativeTo: folder).standardizedFileURL.deletingLastPathComponent().path + "/" }
        let named = contents.inputs.filter { key("/" + ($0.value as NSString).lastPathComponent) == name }
        let exact = named.filter { key(URL(fileURLWithPath: $0.value, relativeTo: folder).path) == wanted }
        if !exact.isEmpty { return Set(exact.keys) }
        return Set(named.filter { input in
            var relative = input.value
            if relative.hasPrefix("/") {
                relative = URL(fileURLWithPath: relative).standardizedFileURL.path
                guard let root, relative.hasPrefix(root) else { return false }
                relative = String(relative.dropFirst(root.count))
            }
            return bases.contains { key($0.appendingPathComponent(relative).path) == wanted }
        }.keys)
    }

    /// The same for every way to write the path of a file.
    private static func key(_ path: String) -> String {
        URL(fileURLWithPath: path).standardizedFileURL.resolvingSymlinksInPath().path
            .precomposedStringWithCanonicalMapping.lowercased()
    }

    // MARK: - Access to the folder

    private func open(_ path: String) {
        var stale = false
        guard let data = folders[path],
              let url = try? URL(resolvingBookmarkData: data, options: .withSecurityScope, relativeTo: nil,
                                 bookmarkDataIsStale: &stale),
              url.startAccessingSecurityScopedResource()
        else { return }
        opened[path] = url
        // Renew a bookmark that has become outdated while it still works.
        if stale { remember(url, as: path) }
    }

    private static func contains(_ folder: String, _ file: URL) -> Bool {
        let folder = URL(fileURLWithPath: folder).resolvingSymlinksInPath().pathComponents
        return file.resolvingSymlinksInPath().pathComponents.starts(with: folder)
    }

    private func askForFolder(of source: URL, in window: NSWindow?, then proceed: @escaping () -> Void) {
        let panel = NSOpenPanel()
        panel.canChooseDirectories = true
        panel.canChooseFiles = false
        // A chapter in a file of its own is usually in a folder inside that of the project.
        let folder = source.deletingLastPathComponent()
        let text = (NSDocumentController.shared.document(for: source) as? TextDocument)?.textStorage.string
        let isMain = text?.contains("\\documentclass") != false
        panel.directoryURL = isMain ? folder : folder.deletingLastPathComponent()
        panel.message = String(localized: "Um das PDF zu finden, braucht Bleistift einmal Zugriff auf den Ordner des Projekts. Wählst du einen Ordner darüber, gilt das für alle Projekte darin.")
        panel.prompt = String(localized: "Zugriff erlauben")
        let handle: (NSApplication.ModalResponse) -> Void = { [weak self] response in
            guard let self, response == .OK, let url = panel.url else { return }
            guard Self.contains(url.path, source) else {
                return alert(String(localized: "„\(source.lastPathComponent)“ liegt nicht in diesem Ordner."),
                             String(localized: "Wähle den Ordner, in dem das PDF und seine Quelldateien liegen, oder einen darüber."), in: window)
            }
            // A folder above one chosen earlier covers that one as well.
            for path in folders.keys where Self.contains(url.path, URL(fileURLWithPath: path)) { forget(path) }
            remember(url, as: url.path)
            proceed()
        }
        if let window {
            // A panel that was just closed is still attached for a moment.
            DispatchQueue.main.async { panel.beginSheetModal(for: window, completionHandler: handle) }
        } else {
            handle(panel.runModal())
        }
    }

    private func remember(_ folder: URL, as path: String) {
        guard let data = try? folder.bookmarkData(options: [.withSecurityScope, .securityScopeAllowOnlyReadAccess],
                                                  includingResourceValuesForKeys: nil, relativeTo: nil) else { return }
        folders[path] = data
        UserDefaults.standard.set(folders, forKey: Self.foldersKey)
    }

    func forget(_ path: String) {
        opened.removeValue(forKey: path)?.stopAccessingSecurityScopedResource()
        folders[path] = nil
        UserDefaults.standard.set(folders, forKey: Self.foldersKey)
    }

    private func alert(_ message: String, _ explanation: String, in window: NSWindow?) {
        let alert = NSAlert()
        alert.messageText = message
        alert.informativeText = explanation
        present(alert, in: window) { _ in }
    }

    private func present(_ alert: NSAlert, in window: NSWindow?, then handle: @escaping (NSApplication.ModalResponse) -> Void) {
        if let window {
            DispatchQueue.main.async { alert.beginSheetModal(for: window, completionHandler: handle) }
        } else {
            handle(alert.runModal())
        }
    }
}

// MARK: - PDF viewers

/// The programs that can show a place in a PDF. Any other one can at least open the PDF, or be
/// used with an address of the user's own.
enum PDFViewer: String, CaseIterable, Identifiable {
    case leser, skim, standard, custom

    static let key = "pdfViewer"
    static let templateKey = "pdfViewerAddress"

    var id: String { rawValue }

    var name: String {
        switch self {
        case .leser: "Leser"
        case .skim: "Skim"
        case .standard: String(localized: "Standard-App für PDF-Dokumente")
        case .custom: String(localized: "Anderer Betrachter")
        }
    }

    /// The viewer chosen in the settings; until then the first one that is installed.
    static var current: PDFViewer {
        UserDefaults.standard.string(forKey: key).flatMap(PDFViewer.init) ?? suggested
    }

    static var suggested: PDFViewer {
        [.leser, .skim].first(where: \.isInstalled) ?? .standard
    }

    var isInstalled: Bool { application != nil }

    private var application: URL? {
        switch self {
        case .leser: NSWorkspace.shared.urlForApplication(withBundleIdentifier: "com.stefanradermacher.leser")
        case .skim: NSWorkspace.shared.urlForApplication(withBundleIdentifier: "net.sourceforge.skim-app.skim")
        case .standard: NSWorkspace.shared.urlForApplication(toOpen: .pdf)
        case .custom: Self.address(from: Self.template, path: "/", page: 1).flatMap { NSWorkspace.shared.urlForApplication(toOpen: $0) }
        }
    }

    private static var template: String { UserDefaults.standard.string(forKey: templateKey) ?? "" }

    /// Opens a PDF and, as far as the viewer can, goes to the place in it.
    func show(_ pdf: URL, at place: SyncTeX.Place?, onFailure fail: @escaping (String) -> Void) {
        guard let application else {
            return fail(self == .custom ? String(localized: "Kein Programm auf diesem Mac öffnet die Adresse aus den Einstellungen.")
                                        : String(localized: "\(name) ist auf diesem Mac nicht installiert."))
        }
        let path = Self.encoded(pdf.path)
        var addresses: [URL?] = []
        switch self {
        case .leser:
            addresses = [pdf]
            // Older versions know no addresses.
            if let place, Self.supports("leser", application) {
                func number(_ value: CGFloat) -> String { String(format: "%.2f", locale: Locale(identifier: "en_US_POSIX"), Double(value)) }
                addresses.append(URL(string: "leser://show?file=\(path)&page=\(place.page)&x=\(number(place.rect.minX))&y=\(number(place.rect.maxY))"
                                     + "&width=\(number(place.rect.width))&height=\(number(place.rect.height))"))
            }
        case .skim:
            var address = "skim://\(path)"
            if let place {
                address += "#page=\(place.page)"
                // Skim puts the point at the upper edge of the window, so a little above the line.
                if let sheet = CGPDFDocument(pdf as CFURL)?.page(at: place.page)?.getBoxRect(.mediaBox) {
                    let x = Int(sheet.minX), y = Int(min(sheet.maxY - place.rect.minY + 100, sheet.maxY))
                    address += "&point=\(x),\(y)"
                }
            }
            addresses = [URL(string: address)]
        case .standard:
            addresses = [pdf]
        case .custom:
            addresses = [Self.address(from: Self.template, path: pdf.path, page: place?.page ?? 1)]
        }
        Task { @MainActor in
            do {
                for case let address? in addresses {
                    try await NSWorkspace.shared.open([address], withApplicationAt: application, configuration: NSWorkspace.OpenConfiguration())
                }
            } catch {
                fail(error.localizedDescription)
            }
        }
        if place == nil { NSSound.beep() }
    }

    private static func supports(_ scheme: String, _ application: URL) -> Bool {
        let types = Bundle(url: application)?.object(forInfoDictionaryKey: "CFBundleURLTypes") as? [[String: Any]] ?? []
        return types.contains { ($0["CFBundleURLSchemes"] as? [String])?.contains(scheme) == true }
    }

    /// Everything but plain letters is encoded, so that no file name changes the address.
    private static func encoded(_ path: String) -> String {
        var plain = CharacterSet(charactersIn: "/-._~")
        plain.insert(charactersIn: "a"..."z")
        plain.insert(charactersIn: "A"..."Z")
        plain.insert(charactersIn: "0"..."9")
        return path.precomposedStringWithCanonicalMapping.addingPercentEncoding(withAllowedCharacters: plain) ?? path
    }

    /// Fills in an address. Nil without a placeholder for the file, or if it is no address; never
    /// one on the web, as the path of the file is nobody's business.
    static func address(from template: String, path: String, page: Int) -> URL? {
        var address = template.trimmingCharacters(in: .whitespacesAndNewlines)
        for (english, german) in ["{file}": "{datei}", "{page}": "{seite}"] {
            address = address.replacingOccurrences(of: english, with: german)
        }
        guard address.contains("{datei}") else { return nil }
        address = address.replacingOccurrences(of: "{datei}", with: encoded(path))
            .replacingOccurrences(of: "{seite}", with: String(page))
        guard let url = URL(string: address, encodingInvalidCharacters: false), let scheme = url.scheme,
              !["file", "http", "https"].contains(scheme.lowercased())
        else { return nil }
        return url
    }
}

// MARK: - The command

extension EditorViewController {
    /// Whether the document can have a PDF to show: a TeX source that has been saved.
    var canShowInPDF: Bool { document.language?.id == "latex" && document.fileURL != nil }

    @objc func showInPDF(_ sender: Any?) {
        guard canShowInPDF, let url = document.fileURL else { return NSSound.beep() }
        PDFJump.shared.show(line: document.lineIndex.lineNumber(at: textView.selectedRange().location), of: url, in: view.window)
    }
}

// MARK: - Settings

struct LaTeXSettings: View {
    @AppStorage(PDFViewer.key) private var viewer = PDFViewer.suggested.rawValue
    @AppStorage(PDFViewer.templateKey) private var template = ""
    private let jump = PDFJump.shared

    var body: some View {
        let chosen = PDFViewer(rawValue: viewer) ?? .suggested
        Form {
            Section {
                Picker("PDF zeigen in:", selection: $viewer) {
                    ForEach(PDFViewer.allCases) { Text($0.name).tag($0.rawValue) }
                }
                if chosen == .custom {
                    TextField("Adresse:", text: $template, prompt: Text("viewer://open?file={datei}&page={seite}"))
                        .autocorrectionDisabled()
                }
                if !chosen.isInstalled {
                    Label {
                        if chosen == .custom {
                            Text("Kein Programm auf diesem Mac öffnet diese Adresse.")
                        } else {
                            Text("Dieses Programm ist auf diesem Mac nicht installiert.")
                        }
                    } icon: {
                        Image(systemName: "exclamationmark.triangle")
                    }
                    .foregroundStyle(.secondary)
                }
            } header: {
                Text("Vom Quelltext zum PDF")
            } footer: {
                Group {
                    switch chosen {
                    case .leser, .skim:
                        Text("„Bearbeiten → Im PDF zeigen“ (⌃⌘J) oder ein Klick mit ⇧⌘ in den Text zeigt die Zeile im PDF. Das Dokument muss dafür mit der Option „-synctex=1“ übersetzt sein.")
                    case .standard:
                        Text("„Bearbeiten → Im PDF zeigen“ (⌃⌘J) öffnet das PDF, springt aber nicht zur Zeile. Das können Leser und Skim.")
                    case .custom:
                        Text("Die Adresse, mit der dein Betrachter ein PDF öffnet. Bleistift setzt für {datei} den Pfad der Datei ein und für {seite} die Seite.")
                    }
                }
                .font(.footnote)
                .foregroundStyle(.secondary)
            }

            if chosen == .leser || chosen == .skim {
                Section {
                    if chosen == .skim {
                        LaTeXCopyRow(title: "Befehl:", text: Bundle.main.url(forResource: "bleistift", withExtension: nil)?.path ?? "")
                        LaTeXCopyRow(title: "Argumente:", text: #"--line %line "%file""#)
                    } else {
                        LabeledContent("Editor in Leser:") { Text(verbatim: "Bleistift") }
                    }
                } header: {
                    Text("Vom PDF zum Quelltext")
                } footer: {
                    Group {
                        if chosen == .skim {
                            Text("Wähle in den Einstellungen von Skim unter „Sync“ einen eigenen Editor und trage Befehl und Argumente ein. Ein Klick mit ⇧⌘ ins PDF öffnet dann die Zeile in Bleistift.")
                        } else {
                            Text("Wähle in den Einstellungen von Leser unter „LaTeX“ Bleistift als Editor. Ein Klick mit ⇧⌘ ins PDF öffnet dann die Zeile in Bleistift.")
                        }
                    }
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                }
            }

            Section("Ordner mit Zugriff") {
                if jump.folders.isEmpty {
                    Text("Noch keine Ordner").foregroundStyle(.secondary)
                } else {
                    ForEach(jump.folders.keys.sorted { $0.localizedStandardCompare($1) == .orderedAscending }, id: \.self) { path in
                        LabeledContent {
                            Button("Entfernen") { jump.forget(path) }
                        } label: {
                            Text((path as NSString).lastPathComponent)
                                .lineLimit(1)
                                .truncationMode(.middle)
                                .help(path)
                        }
                    }
                }
            }
        }
        .formStyle(.grouped)
        .scrollDisabled(true)
    }
}

/// A text to copy into the settings of another program.
private struct LaTeXCopyRow: View {
    let title: LocalizedStringKey
    let text: String
    @State private var copied = false

    var body: some View {
        LabeledContent(title) {
            HStack(spacing: 8) {
                Text(verbatim: text)
                    .lineLimit(1)
                    .truncationMode(.middle)
                    .help(text)
                Button {
                    NSPasteboard.general.clearContents()
                    NSPasteboard.general.setString(text, forType: .string)
                    copied = true
                } label: {
                    Image(systemName: copied ? "checkmark" : "doc.on.doc").frame(width: 16)
                }
                .buttonStyle(.borderless)
                .help("Kopieren")
                .accessibilityLabel("Kopieren")
                .task(id: copied) {
                    guard copied, (try? await Task.sleep(for: .seconds(1.5))) != nil else { return }
                    copied = false
                }
            }
        }
    }
}
