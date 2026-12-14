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

/// The command bleistift for the Terminal. The script comes with the app
/// (Contents/Resources/bleistift), so each update brings it up to date. Linking it into
/// /usr/local/bin is not allowed to a sandboxed app, so an installer package from the project's
/// releases on GitHub does that, signed and notarized (scripts/make_cli_pkg.sh).
///
/// The sandbox does not let Bleistift look into /usr/local/bin, but it may read
/// /Library/Preferences. There the package notes that it linked the command, and
/// bleistift --uninstall removes the note with the link. Bleistift never goes online for it.
enum CommandLineTool {
    /// The release holding the package; a new one only when the package itself changes.
    static let packageRelease = "cli-1"

    static var downloadURL: URL {
        URL(string: "https://github.com/stefanradermacher/bleistift/releases/download/\(packageRelease)/Bleistift-Command-Line-Tool.pkg")!
    }

    /// Written by the package when it links the command (cli/package/scripts).
    static let receiptPath = "/Library/Preferences/com.stefanradermacher.bleistift.cli.plist"

    static var isInstalled: Bool {
        guard let data = FileManager.default.contents(atPath: receiptPath),
              let plist = try? PropertyListSerialization.propertyList(from: data, format: nil) as? [String: Any]
        else { return false }
        return plist["Installed"] as? Bool ?? false
    }

    /// Bleistift → Befehlszeilen-Werkzeug installieren …: explains the command and offers the
    /// download, or says that it is installed and how to remove it.
    @MainActor
    static func showInstaller() {
        let alert = NSAlert()
        let explanation = String(localized: "Mit dem Befehl bleistift öffnest du Dateien aus dem Terminal, zum Beispiel mit bleistift notizen.txt. Fehlende Dateien legt er an, und git diff | bleistift öffnet die Ausgabe eines Befehls als neuen Text.")
        let installed = isInstalled
        if installed {
            alert.messageText = String(localized: "Der Befehl „bleistift“ ist installiert")
            alert.informativeText = explanation + "\n\n" + String(localized: "Er kommt mit Bleistift und ist mit jedem Update auf dem neuesten Stand. Entfernen lässt er sich im Terminal mit bleistift --uninstall, zusammen mit dem Kurzbefehl b.")
            alert.addButton(withTitle: String(localized: "OK"))
        } else {
            alert.messageText = String(localized: "Befehl „bleistift“ installieren?")
            alert.informativeText = explanation + "\n\n" + String(localized: "Bleistift lädt dazu ein Installationspaket von GitHub in den Download-Ordner. Öffne es dort: Das Installationsprogramm von macOS legt den Befehl nach /usr/local/bin und fragt dafür nach deinem Passwort. Unter „Anpassen“ lässt sich zusätzlich der Kurzbefehl b wählen.")
            alert.addButton(withTitle: String(localized: "Herunterladen"))
            alert.addButton(withTitle: String(localized: "Abbrechen"))
        }
        if alert.runModal() == .alertFirstButtonReturn, !installed {
            NSWorkspace.shared.open(downloadURL)
        }
    }
}

/// Settings → General: whether the command is installed, with the way to install it.
struct CommandLineToolSettingsRow: View {
    @State private var installed = CommandLineTool.isInstalled

    var body: some View {
        LabeledContent("Befehlszeile:") {
            HStack {
                if installed {
                    Label { Text(verbatim: "bleistift") } icon: { Image(systemName: "checkmark") }
                } else {
                    Text("nicht installiert").foregroundStyle(.secondary)
                    Button("Installieren …") {
                        CommandLineTool.showInstaller()
                        installed = CommandLineTool.isInstalled
                    }
                }
            }
        }
        .onReceive(NotificationCenter.default.publisher(for: NSApplication.didBecomeActiveNotification)) { _ in
            installed = CommandLineTool.isInstalled
        }
    }
}
