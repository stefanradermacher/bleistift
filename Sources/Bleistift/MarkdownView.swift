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

/// The three ways to look at a Markdown file.
enum MarkdownView: String, CaseIterable {
    case text, both, preview

    var title: String {
        switch self {
        case .text: String(localized: "Nur Text")
        case .both: String(localized: "Text und Vorschau")
        case .preview: String(localized: "Nur Vorschau")
        }
    }

    var symbol: String {
        switch self {
        case .text: "text.alignleft"
        case .both: "rectangle.split.2x1"
        case .preview: "eye"
        }
    }

    var toolTip: String {
        switch self {
        case .text: title + " (⌃⌥⌘P)"
        case .both: title + " (⌥⌘P)"
        case .preview: title + " (⌃⌘P)"
        }
    }
}

/// What the editor keeps for the views of a Markdown file.
struct MarkdownViewState {
    var view = MarkdownView.text
    /// The view chosen by hand, which is remembered for the file; nil follows the setting.
    var chosen: MarkdownView?
    /// The window has appeared, and the setting or the remembered view was applied.
    var isOpened = false
    var preview: MarkdownPreview?
    /// Share of the width for the text beside the preview.
    var share = 0.5
    /// The place the preview alone shows at the top, as a line of the text and a part of it.
    var line = 1.0
    /// Where the panes stood when the preview took their place, and the line of the active one.
    var tops: [Int] = []
    var activeIndex = 0
    var startLine = 1.0
    let noUndo = UndoManager()
    var update: DispatchWorkItem?
    var observer: NSObjectProtocol?

    /// The top line of a pane hidden behind the preview: the active one follows the preview,
    /// the other stays where it was. nil while the text is visible.
    func top(ofPane index: Int, in document: TextDocument) -> Int? {
        guard view == .preview, tops.indices.contains(index) else { return nil }
        let length = document.textStorage.length
        guard index == activeIndex, line != startLine else { return min(tops[index], length) }
        // A little tolerance, so a line that starts at the very top counts as visible.
        let number = Int(line + 0.1).clamped(to: 1...document.lineIndex.lineCount)
        return document.lineIndex.start(ofLine: number)
    }
}

/// The text and the preview side by side. Without the text there is nothing to divide.
final class ContentSplitView: NSSplitView {
    var hidesDivider = false
    override var dividerThickness: CGFloat { hidesDivider ? 0 : super.dividerThickness }

    override func drawDivider(in rect: NSRect) {
        if !hidesDivider { super.drawDivider(in: rect) }
    }
}

extension EditorViewController {
    var isMarkdown: Bool { document.language?.id == "markdown" }

    /// Commands of the editor that change the text or arrange its panes; the preview alone
    /// offers neither.
    static let textActions: Set<Selector> = [
        #selector(showReplaceBar(_:)), #selector(selectAllMatches(_:)), #selector(runUserScript(_:)),
        #selector(splitSideBySide(_:)), #selector(splitStacked(_:)), #selector(closeSplit(_:)), #selector(focusOtherPane(_:)),
    ]

    // MARK: - Choosing

    /// ⌃⌥⌘P: only the text, from either of the others.
    @objc func showMarkdownText(_ sender: Any?) { chooseMarkdownView(.text) }

    /// ⌥⌘P: the preview beside the text; a second time, only the text again.
    @objc func togglePreviewBeside(_ sender: Any?) { chooseMarkdownView(markdown.view == .both ? .text : .both) }

    /// ⌃⌘P: the preview alone; a second time, only the text again.
    @objc func togglePreviewOnly(_ sender: Any?) { chooseMarkdownView(markdown.view == .preview ? .text : .preview) }

    /// A choice that agrees with the setting is not remembered, so a later change of the setting
    /// applies to the file.
    func chooseMarkdownView(_ view: MarkdownView) {
        guard isMarkdown else { return }
        markdown.chosen = view == defaultMarkdownView ? nil : view
        showMarkdownView(view)
        SessionStore.shared.setNeedsSave()
    }

    /// The setting is for files with something to read: an empty preview would only be in the
    /// way of typing.
    private var defaultMarkdownView: MarkdownView {
        isMarkdown && document.fileURL != nil && document.textStorage.length > 0 && !document.isLogFile
            ? Preferences.markdownViewValue : .text
    }

    /// When the window first appears, with the state it was left with, if any.
    func openMarkdownView(_ state: ViewState?) {
        if let state {
            markdown.chosen = state.markdownView.flatMap(MarkdownView.init(rawValue:)) ?? (state.preview != nil ? .both : nil)
            markdown.share = state.previewShare ?? state.preview ?? 0.5
        } else if markdown.isOpened {
            return
        }
        markdown.isOpened = true
        statusBar.showMarkdownView(isMarkdown ? markdown.view : nil)
        guard isMarkdown else { return }
        showMarkdownView(markdown.chosen ?? defaultMarkdownView, top: state?.topOffset)
    }

    func markdownLanguageDidChange() {
        if !isMarkdown, markdown.view != .text {
            markdown.chosen = nil
            showMarkdownView(.text)
        }
        statusBar.showMarkdownView(isMarkdown ? markdown.view : nil)
    }

    func record(into state: inout ViewState) {
        state.markdownView = markdown.chosen?.rawValue
        if markdown.view == .both { state.previewShare = previewShare } else if markdown.share != 0.5 { state.previewShare = markdown.share }
    }

    // MARK: - Switching

    /// Shows the view at the place the last one showed.
    private func showMarkdownView(_ view: MarkdownView, top: Int? = nil) {
        let old = markdown.view
        guard view != old else { return }
        let focusedBar = (self.view.window?.firstResponder as? NSView)?.isDescendant(of: search.bar) == true
        if old == .both { markdown.share = previewShare }

        var tops = panes.indices.map { markdown.top(ofPane: $0, in: document) ?? panes[$0].topOffset }
        let active = panes.firstIndex { $0 === activePane } ?? 0
        if let top { tops[active] = min(top, document.textStorage.length) }
        let line = old == .preview ? markdown.line : Double(document.lineIndex.lineNumber(at: tops[active]))

        markdown.view = view
        if view == .preview {
            markdown.tops = tops
            markdown.activeIndex = active
            markdown.line = line
            markdown.startLine = line
        }
        view == .text ? removePreview() : addPreview()
        splitView.isHidden = view == .preview
        contentSplit.hidesDivider = view == .preview
        contentSplit.adjustSubviews()
        contentSplit.layoutSubtreeIfNeeded()
        if view == .both {
            let width = contentSplit.bounds.width - contentSplit.dividerThickness
            contentSplit.setPosition(width * CGFloat(markdown.share.clamped(to: 0.2...0.8)), ofDividerAt: 0)
        }
        if view != .preview {
            // The text wraps anew in its new width, at once and again when it is drawn; each
            // time the place has to be found again.
            self.view.layoutSubtreeIfNeeded()
            restore(tops)
            DispatchQueue.main.async { [weak self] in
                guard let self, markdown.view == view else { return }
                restore(tops)
                syncPreviewToText()
            }
        }
        markdown.preview?.scroll(toLine: line)
        search.retarget(preview: view == .preview ? markdown.preview : nil)
        attachMarks(to: view == .preview ? markdown.preview! : activePane.scrollView)
        statusBar.showMarkdownView(view)
        inspector.selectionDidChange()
        if !focusedBar { focusContent() }
    }

    private func restore(_ tops: [Int]) {
        for (pane, top) in zip(panes, tops) { pane.scrollAfterResize(toOffset: top) }
    }

    /// The keyboard goes to the text, or to the preview while it is alone.
    func focusContent() {
        if markdown.view == .preview, let preview = markdown.preview {
            preview.focus()
        } else {
            view.window?.makeFirstResponder(textView)
        }
    }

    private func addPreview() {
        guard markdown.preview == nil else { return }
        let preview = MarkdownPreview(baseURL: document.fileURL?.deletingLastPathComponent())
        markdown.preview = preview
        preview.onScroll = { [weak self] line in self?.previewDidScroll(to: line) }
        preview.onCancel = { [weak self] in self?.search.close() }
        contentSplit.addArrangedSubview(preview)
        updatePreviewZoom()
        renderPreview()
        // The preview follows the text a moment after each change.
        markdown.observer = NotificationCenter.default.addObserver(
            forName: NSTextStorage.didProcessEditingNotification, object: document.textStorage, queue: .main
        ) { [weak self] _ in
            guard let self, document.textStorage.editedMask.contains(.editedCharacters) else { return }
            markdown.update?.cancel()
            let work = DispatchWorkItem { [weak self] in
                guard let self else { return }
                renderPreview()
                markdown.view == .preview ? markdown.preview?.scroll(toLine: markdown.line) : syncPreviewToText()
            }
            markdown.update = work
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.25, execute: work)
        }
    }

    private func removePreview() {
        markdown.update?.cancel()
        if let observer = markdown.observer { NotificationCenter.default.removeObserver(observer) }
        markdown.observer = nil
        markdown.preview?.removeFromSuperview()
        markdown.preview = nil
    }

    private func renderPreview() {
        guard let preview = markdown.preview else { return }
        let folder = document.fileURL?.deletingLastPathComponent()
        let html = MarkdownRenderer.html(from: document.textStorage.string) { url in Self.imageSource(url, relativeTo: folder) }
        preview.show(html: html, lineCount: document.lineIndex.lineCount)
    }

    private var previewShare: Double {
        guard let first = contentSplit.arrangedSubviews.first, contentSplit.bounds.width > 0 else { return markdown.share }
        return Double(first.frame.width / (contentSplit.bounds.width - contentSplit.dividerThickness))
    }

    /// The font size of the document counts for the preview as well, against its own size.
    func updatePreviewZoom() {
        markdown.preview?.zoom = currentFont.pointSize / Preferences.font.pointSize
    }

    // MARK: - Place

    /// Beside the text, the preview shows the place at the top of the active pane.
    func syncPreviewToText() {
        guard markdown.view == .both, let preview = markdown.preview else { return }
        preview.scroll(toLine: Double(document.lineIndex.lineNumber(at: activePane.topOffset)))
    }

    private func previewDidScroll(to line: Double) {
        guard markdown.view == .preview else { return }
        markdown.line = line
        inspector.selectionDidChange()
        SessionStore.shared.setNeedsSave()
    }

    /// The place the outline marks: the insertion point, or the top of the preview while it is
    /// alone.
    var outlineLocation: Int {
        markdown.top(ofPane: markdown.activeIndex, in: document) ?? textView.selectedRange().location
    }

    /// Shows a place of the text in the preview, if only that is visible.
    func revealInPreview(_ location: Int) -> Bool {
        guard markdown.view == .preview, let preview = markdown.preview else { return false }
        preview.reveal(line: document.lineIndex.lineNumber(at: location))
        return true
    }

    // MARK: - Images

    /// An image of the document as a data URL, if the app may read it. In the sandbox that is
    /// usually not the case for files next to the document; images from the web are never loaded.
    private static func imageSource(_ url: URL, relativeTo folder: URL?) -> String? {
        if url.scheme == "data" { return url.absoluteString }
        guard url.scheme == nil || url.isFileURL, let folder else { return nil }
        let file = url.isFileURL ? url : URL(fileURLWithPath: url.relativeString.removingPercentEncoding ?? url.relativeString, relativeTo: folder)
        guard let data = try? Data(contentsOf: file), data.count < 20_000_000 else { return nil }
        let types = ["png": "image/png", "jpg": "image/jpeg", "jpeg": "image/jpeg", "gif": "image/gif",
                     "svg": "image/svg+xml", "webp": "image/webp", "heic": "image/heic"]
        guard let type = types[file.pathExtension.lowercased()] else { return nil }
        return "data:\(type);base64,\(data.base64EncodedString())"
    }
}
