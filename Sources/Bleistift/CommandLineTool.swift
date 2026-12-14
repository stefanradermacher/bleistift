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

/// The command bleistift for the Terminal (cli/bleistift). A sandboxed app may not install it
/// itself, so it comes as an installer package from the project's releases on GitHub, signed
/// and notarized (scripts/make_cli_pkg.sh); macOS's installer puts it into /usr/local/bin.
///
/// The sandbox does not let Bleistift look into /usr/local/bin, but it may read
/// /Library/Preferences. There the package notes the version it installed, and
/// bleistift --uninstall removes the note with the command. Bleistift never goes online for it.
enum CommandLineTool {
    static let path = "/usr/local/bin/bleistift"

    enum Status: Equatable {
        case notInstalled
        case current(Int)
        case outdated(installed: Int, available: Int)
    }

    /// The version this Bleistift comes with, from its Info.plist; the script compares it too.
    static var availableVersion: Int {
        Bundle.main.object(forInfoDictionaryKey: "BleistiftCommandLineToolVersion") as? Int ?? 1
    }

    /// The package of this version; each version has a release of its own, so the link stays valid.
    static var downloadURL: URL {
        URL(string: "https://github.com/stefanradermacher/bleistift/releases/download/cli-\(availableVersion)/Bleistift-Command-Line-Tool.pkg")!
    }

    /// Written by the package when it installs the command (cli/package/scripts).
    static let receiptPath = "/Library/Preferences/com.stefanradermacher.bleistift.cli.plist"

    /// The version the package noted when it installed the command.
    static var installedVersion: Int? {
        guard let data = FileManager.default.contents(atPath: receiptPath),
              let plist = try? PropertyListSerialization.propertyList(from: data, format: nil) as? [String: Any]
        else { return nil }
        return plist["Version"] as? Int
    }

    static var status: Status {
        guard let installed = installedVersion else { return .notInstalled }
        return installed < availableVersion ? .outdated(installed: installed, available: availableVersion) : .current(installed)
    }

    /// Bleistift → Befehlszeilen-Werkzeug installieren …: explains the command and offers the
    /// download, or says that it is installed and how to use it.
    @MainActor
    static func showInstaller() {
        let alert = NSAlert()
        let explanation = String(localized: "Mit dem Befehl bleistift öffnest du Dateien aus dem Terminal, zum Beispiel mit bleistift notizen.txt. Fehlende Dateien legt er an, und git diff | bleistift öffnet die Ausgabe eines Befehls als neuen Text.")
        let download = String(localized: "Bleistift lädt dazu ein Installationspaket von GitHub in den Download-Ordner. Öffne es dort: Das Installationsprogramm von macOS legt den Befehl nach /usr/local/bin und fragt dafür nach deinem Passwort. Unter „Anpassen“ lässt sich zusätzlich der Kurzbefehl b wählen.")
        switch status {
        case .notInstalled:
            alert.messageText = String(localized: "Befehl „bleistift“ installieren?")
            alert.informativeText = explanation + "\n\n" + download
            alert.addButton(withTitle: String(localized: "Herunterladen"))
            alert.addButton(withTitle: String(localized: "Abbrechen"))
        case let .outdated(installed, available):
            alert.messageText = String(localized: "Neue Version des Befehls „bleistift“")
            alert.informativeText = String(localized: "Installiert ist Version \(installed), mit dieser Version von Bleistift kommt Version \(available).") + "\n\n" + download
            alert.addButton(withTitle: String(localized: "Herunterladen"))
            alert.addButton(withTitle: String(localized: "Abbrechen"))
        case let .current(version):
            alert.messageText = String(localized: "Der Befehl „bleistift“ ist installiert")
            alert.informativeText = explanation + "\n\n" + String(localized: "Version \(version) liegt in /usr/local/bin. Entfernen lässt er sich im Terminal mit bleistift --uninstall, zusammen mit dem Kurzbefehl b.")
            alert.addButton(withTitle: String(localized: "OK"))
        }
        if alert.runModal() == .alertFirstButtonReturn, status != .current(installedVersion ?? 0) {
            NSWorkspace.shared.open(downloadURL)
        }
    }
}

/// Settings → General: whether the command is installed, with the way to install it.
struct CommandLineToolSettingsRow: View {
    @State private var status = CommandLineTool.status

    var body: some View {
        LabeledContent("Befehlszeile:") {
            HStack {
                switch status {
                case .notInstalled:
                    Text("nicht installiert").foregroundStyle(.secondary)
                    Button("Installieren …") { install() }
                case let .outdated(installed, available):
                    Text("Version \(installed), neu: \(available)").foregroundStyle(.secondary)
                    Button("Aktualisieren …") { install() }
                case .current:
                    Label { Text(verbatim: "bleistift") } icon: { Image(systemName: "checkmark") }
                        .help(CommandLineTool.path)
                }
            }
        }
        .onReceive(NotificationCenter.default.publisher(for: NSApplication.didBecomeActiveNotification)) { _ in
            status = CommandLineTool.status
        }
    }

    private func install() {
        CommandLineTool.showInstaller()
        status = CommandLineTool.status
    }
}
