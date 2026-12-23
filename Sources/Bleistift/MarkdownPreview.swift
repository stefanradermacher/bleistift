import AppKit
import WebKit

/// The Markdown preview beside the text or in its place: the HTML of MarkdownRenderer in a web
/// view that loads nothing from the network and runs no code from the document. Links open in
/// the browser.
///
/// The page is loaded once; afterwards only its content is replaced, so it keeps its scroll
/// position and does not flicker while typing. Places are lines of the source: each block knows
/// the line it starts at, and between two blocks the place is interpolated. The app's own script
/// for that runs in a world of its own, apart from the page.
final class MarkdownPreview: NSView, WKNavigationDelegate, WKScriptMessageHandler {
    private let webView: PreviewWebView
    private var isLoaded = false
    /// Calls made before the page was loaded.
    private var pending: [() -> Void] = []

    /// The text as shown, for searching; blocks are separated by line breaks.
    private(set) var plainText = ""
    var onTextChange: (() -> Void)?
    /// The user scrolled; the line now at the top.
    var onScroll: ((Double) -> Void)?
    /// Esc.
    var onCancel: (() -> Void)? {
        didSet { webView.onCancel = onCancel }
    }

    var zoom: CGFloat = 1 {
        didSet { if zoom != oldValue { webView.pageZoom = zoom } }
    }

    init(baseURL: URL?) {
        let configuration = WKWebViewConfiguration()
        configuration.websiteDataStore = .nonPersistent()
        configuration.defaultWebpagePreferences.allowsContentJavaScript = false
        configuration.userContentController.addUserScript(
            WKUserScript(source: Self.script, injectionTime: .atDocumentEnd, forMainFrameOnly: true, in: .defaultClient))
        webView = PreviewWebView(frame: .zero, configuration: configuration)
        super.init(frame: .zero)
        configuration.userContentController.add(WeakMessageHandler(self), contentWorld: .defaultClient, name: "scrolled")
        webView.navigationDelegate = self
        webView.setValue(false, forKey: "drawsBackground")
        // Dropped files would replace the page; the window opens them instead.
        webView.unregisterDraggedTypes()
        webView.translatesAutoresizingMaskIntoConstraints = false
        addSubview(webView)
        NSLayoutConstraint.activate([
            webView.topAnchor.constraint(equalTo: topAnchor),
            webView.bottomAnchor.constraint(equalTo: bottomAnchor),
            webView.leadingAnchor.constraint(equalTo: leadingAnchor),
            webView.trailingAnchor.constraint(equalTo: trailingAnchor),
        ])
        webView.loadHTMLString(Self.page, baseURL: baseURL)
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) is not supported") }

    func focus() { window?.makeFirstResponder(webView) }

    /// Runs a call of the script below, once the page is loaded.
    private func call(_ body: String, _ arguments: [String: Any] = [:], then completion: ((Any?) -> Void)? = nil) {
        guard isLoaded else {
            pending.append { [weak self] in self?.call(body, arguments, then: completion) }
            return
        }
        webView.callAsyncJavaScript(body, arguments: arguments, in: nil, in: .defaultClient) { result in
            switch result {
            case .success(let value): completion?(value)
            case .failure(let error):
                #if DEBUG
                NSLog("PREVIEW Fehler: %@", String(describing: error))
                #endif
            }
        }
    }

    func show(html: String, lineCount: Int) {
        call("return preview.show(html, lineCount)", ["html": html, "lineCount": lineCount]) { [weak self] text in
            guard let self, let text = text as? String else { return }
            plainText = text
            onTextChange?()
        }
    }

    // MARK: - Places

    /// Brings the line to the top.
    func scroll(toLine line: Double) {
        call("preview.scrollToLine(line)", ["line": line])
    }

    /// Goes to a line, as from the outline, and shows it for a moment.
    func reveal(line: Int) {
        call("preview.reveal(line)", ["line": line])
    }

    func userContentController(_ controller: WKUserContentController, didReceive message: WKScriptMessage) {
        if let line = message.body as? Double { onScroll?(line) }
    }

    // MARK: - Searching

    /// The selected text, and where in the plain text the visible part begins.
    func searchStart(_ completion: @escaping (String, Int) -> Void) {
        call("return preview.searchStart()") { value in
            let values = value as? [Any]
            completion(values?.first as? String ?? "", values?.last as? Int ?? 0)
        }
    }

    /// Marks the matches; the completion gets their places from 0 (top) to 1 (bottom).
    func highlight(_ ranges: [NSRange], completion: @escaping ([CGFloat]) -> Void) {
        call("return preview.highlight(ranges)", ["ranges": ranges.map { [$0.location, $0.length] }]) { value in
            completion((value as? [Double] ?? []).map { CGFloat($0) })
        }
    }

    func showCurrentMatch(_ range: NSRange) {
        call("preview.showCurrent(location, length)", ["location": range.location, "length": range.length])
    }

    func clearHighlights() { call("preview.clear()") }

    func select(_ range: NSRange) {
        call("preview.select(location, length)", ["location": range.location, "length": range.length])
    }

    #if DEBUG
    func debugScroll(to share: Double) {
        call("window.scrollTo(0, share * (document.documentElement.scrollHeight - window.innerHeight))", ["share": share])
    }
    #endif

    // MARK: - WKNavigationDelegate

    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        #if DEBUG
        NSLog("PREVIEW geladen")
        #endif
        isLoaded = true
        let calls = pending
        pending = []
        calls.forEach { $0() }
    }

    /// Only the page itself is loaded here; links go to the browser.
    func webView(_ webView: WKWebView, decidePolicyFor action: WKNavigationAction,
                 decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
        if action.navigationType == .linkActivated, let url = action.request.url {
            if url.fragment != nil, url.scheme == "about" || url.isFileURL {
                return decisionHandler(.allow)
            }
            NSWorkspace.shared.open(url)
            return decisionHandler(.cancel)
        }
        decisionHandler(action.navigationType == .other ? .allow : .cancel)
    }

    func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: Error) {
        #if DEBUG
        NSLog("PREVIEW Laden fehlgeschlagen: %@", String(describing: error))
        #endif
    }

    func webView(_ webView: WKWebView, didFailProvisionalNavigation navigation: WKNavigation!, withError error: Error) {
        #if DEBUG
        NSLog("PREVIEW Laden fehlgeschlagen (vorläufig): %@", String(describing: error))
        #endif
    }

    func webViewWebContentProcessDidTerminate(_ webView: WKWebView) {
        #if DEBUG
        NSLog("PREVIEW Webprozess beendet")
        #endif
    }

    // MARK: - Script

    private static let script = #"""
    const preview = (() => {
      const content = document.getElementById('content');
      const margin = 12;
      let lineCount = 1, anchors = null, layout = '';
      let line = 1;        // the line at the top
      let setY = null;     // where the app itself scrolled to
      let segments = [];   // [text node, its start in the plain text]
      let length = 0;

      // Lines and their heights: every block that starts further down than the one before.
      function places() {
        const now = innerWidth + '/' + content.offsetHeight;
        if (anchors && layout === now) return anchors;
        layout = now;
        anchors = [[1, 0]];
        for (const block of content.querySelectorAll('[data-line]')) {
          const number = Number(block.dataset.line);
          if (number > anchors[anchors.length - 1][0]) anchors.push([number, block.getBoundingClientRect().top + scrollY]);
        }
        anchors.push([lineCount + 1, content.getBoundingClientRect().bottom + scrollY]);
        return anchors;
      }

      // From one column of the places to the other, in proportion between two of them.
      function convert(value, from, to) {
        const list = places();
        let i = 1;
        while (i < list.length - 1 && list[i][from] <= value) i++;
        const a = list[i - 1], b = list[i];
        const share = b[from] > a[from] ? (value - a[from]) / (b[from] - a[from]) : 0;
        return a[to] + (b[to] - a[to]) * Math.min(Math.max(share, 0), 1);
      }

      function scrollToLine(number) {
        line = number;
        scrollTo(0, number <= 1 ? 0 : Math.max(0, convert(number, 0, 1) - margin));
        setY = scrollY;
      }

      let scheduled = false;
      addEventListener('scroll', () => {
        // The app's own scrolling is not reported: near the end the page cannot show every
        // line at the top, and the place would be lost.
        if (scheduled || (setY !== null && Math.abs(scrollY - setY) < 2)) return;
        scheduled = true;
        requestAnimationFrame(() => {
          scheduled = false;
          if (setY !== null && Math.abs(scrollY - setY) < 2) return;
          setY = null;
          line = scrollY <= 0 ? 1 : convert(scrollY + margin, 1, 0);
          webkit.messageHandlers.scrolled.postMessage(line);
        });
      });
      // Text wraps anew in another width; the place stays.
      addEventListener('resize', () => scrollToLine(line));

      function show(html, count) {
        clear();
        content.innerHTML = html;
        lineCount = count;
        anchors = null;
        segments = [];
        let text = '', last = null;
        const walker = document.createTreeWalker(content, NodeFilter.SHOW_TEXT | NodeFilter.SHOW_ELEMENT);
        while (walker.nextNode()) {
          const node = walker.currentNode;
          if (node.nodeType === Node.ELEMENT_NODE) {
            if (node.tagName === 'BR') text += '\n';
            continue;
          }
          const block = node.parentElement.closest('p, h1, h2, h3, h4, h5, h6, th, td, pre');
          if (!block) continue;
          if (last && block !== last) text += '\n';
          last = block;
          segments.push([node, text.length]);
          // Line breaks of the source are spaces in the paragraph.
          text += block.tagName === 'PRE' ? node.data : node.data.replace(/\n/g, ' ');
        }
        length = text.length;
        return text;
      }

      function segment(offset) {
        let low = 0, high = segments.length - 1;
        while (low < high) {
          const middle = (low + high + 1) >> 1;
          if (segments[middle][1] <= offset) low = middle; else high = middle - 1;
        }
        return segments[low];
      }

      function range(location, count) {
        const result = document.createRange();
        const [first, start] = segment(location);
        const [last, end] = segment(location + count - 1);
        result.setStart(first, Math.min(location - start, first.length));
        result.setEnd(last, Math.min(location + count - end, last.length));
        return result;
      }

      function bringIntoView(found) {
        const box = found.getBoundingClientRect();
        if (box.top < 40 || box.bottom > innerHeight - 40) scrollBy(0, box.top - innerHeight / 3);
        // A long line of code or a wide table scrolls sideways by itself.
        const scroller = found.startContainer.parentElement.closest('pre');
        if (scroller) {
          const outer = scroller.getBoundingClientRect();
          if (box.left < outer.left || box.right > outer.right) scroller.scrollLeft += box.left - outer.left - outer.width / 3;
        }
      }

      function highlight(ranges) {
        const found = ranges.map(r => range(r[0], r[1]));
        CSS.highlights.set('found', new Highlight(...found));
        const height = document.documentElement.scrollHeight;
        return found.map(r => (r.getBoundingClientRect().top + scrollY) / height);
      }

      function showCurrent(location, count) {
        const found = range(location, count);
        const current = new Highlight(found);
        current.priority = 1;
        CSS.highlights.set('current', current);
        bringIntoView(found);
      }

      function clear() { CSS.highlights.clear(); }

      function select(location, count) {
        const found = range(location, count);
        getSelection().removeAllRanges();
        getSelection().addRange(found);
        bringIntoView(found);
      }

      function searchStart() {
        const test = document.createRange();
        for (const [node, start] of segments) {
          test.selectNodeContents(node);
          if (test.getBoundingClientRect().bottom > 0) return [getSelection().toString(), start];
        }
        return [getSelection().toString(), 0];
      }

      function reveal(number) {
        scrollToLine(number);
        webkit.messageHandlers.scrolled.postMessage(number);
        let target = null;
        for (const block of content.querySelectorAll('[data-line]')) {
          if (Number(block.dataset.line) > number) break;
          target = block;
        }
        if (target) target.animate([{ backgroundColor: 'rgb(255 214 10 / 0.5)' }, { backgroundColor: 'transparent' }], 900);
      }

      return { show, scrollToLine, reveal, searchStart, highlight, showCurrent, clear, select };
    })();
    """#

    // MARK: - Page

    /// Nothing from the network, no scripts from the document: the content security policy
    /// allows only the styles below and images next to the file.
    private static let page = """
    <!DOCTYPE html>
    <html><head><meta charset="utf-8">
    <meta http-equiv="Content-Security-Policy" content="default-src 'none'; style-src 'unsafe-inline'; img-src file: data:">
    <style>
    :root { color-scheme: light dark; --text: #1d1d1f; --quiet: #6e6e73; --line: #d2d2d7; --code: #f2f2f5; --accent: #3f6fb4; }
    @media (prefers-color-scheme: dark) { :root { --text: #e8e8ed; --quiet: #98989d; --line: #3a3a3c; --code: #2c2c2e; --accent: #6e9cdc; } }
    html { font: 15px/1.6 -apple-system, "SF Pro Text", sans-serif; color: var(--text); background: transparent; }
    body { max-width: 40em; margin: 0 auto; padding: 18px 28px 40vh; -webkit-font-smoothing: antialiased; }
    h1, h2, h3, h4, h5, h6 { line-height: 1.25; margin: 1.4em 0 0.5em; }
    h1 { font-size: 1.9em; } h2 { font-size: 1.45em; border-bottom: 1px solid var(--line); padding-bottom: 0.2em; }
    h3 { font-size: 1.2em; } h4, h5, h6 { font-size: 1em; }
    p, ul, ol, blockquote, pre, table { margin: 0 0 0.9em; }
    a { color: var(--accent); text-decoration: none; } a:hover { text-decoration: underline; }
    code { font: 0.88em ui-monospace, "SF Mono", Menlo, monospace; background: var(--code); border-radius: 4px; padding: 0.1em 0.3em; }
    pre { background: var(--code); border-radius: 6px; padding: 0.8em 1em; overflow-x: auto; }
    pre code { background: none; padding: 0; font-size: 0.85em; }
    blockquote { margin-left: 0; padding-left: 1em; border-left: 3px solid var(--line); color: var(--quiet); }
    li > p { margin: 0; } li.task { list-style: none; } li.task input { margin: 0 0.4em 0 -1.4em; }
    table { border-collapse: collapse; } th, td { border: 1px solid var(--line); padding: 0.3em 0.7em; } th { background: var(--code); }
    hr { border: 0; border-top: 1px solid var(--line); margin: 1.5em 0; }
    img { max-width: 100%; }
    .missing-image { display: inline-block; border: 1px dashed var(--line); border-radius: 4px; padding: 0.2em 0.6em; color: var(--quiet); font-size: 0.9em; }
    ::highlight(found) { background-color: rgb(255 214 10 / 0.4); }
    ::highlight(current) { background-color: rgb(255 159 10 / 0.95); color: #1d1d1f; }
    .missing-image::before { content: "▧ "; }
    </style></head>
    <body><div id="content"></div></body></html>
    """
}

/// The web view of the preview; Esc closes the find bar, as in the text.
private final class PreviewWebView: WKWebView {
    var onCancel: (() -> Void)?

    override func keyDown(with event: NSEvent) {
        if event.charactersIgnoringModifiers == "\u{1B}" { onCancel?() } else { super.keyDown(with: event) }
    }
}

/// The content controller keeps its handler alive; this one lets go of the preview.
private final class WeakMessageHandler: NSObject, WKScriptMessageHandler {
    private weak var target: WKScriptMessageHandler?

    init(_ target: WKScriptMessageHandler) { self.target = target }

    func userContentController(_ controller: WKUserContentController, didReceive message: WKScriptMessage) {
        target?.userContentController(controller, didReceive: message)
    }
}
