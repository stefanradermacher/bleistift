<p align="center">
  <img src="Resources/Assets.xcassets/AppIcon.appiconset/icon_128x128@2x.png" alt="Bleistift app icon" width="128">
</p>

<h1 align="center">Bleistift</h1>

<p align="center">A free, open-source text editor for Mac. For text, markup, and code.</p>

<p align="center">
  <a href="https://apps.apple.com/app/id6839185597"><strong>Download on the Mac App Store</strong></a>
</p>

<p align="center">
  <a href="https://stefanradermacher.com/projects/bleistift">Website</a> ·
  <a href="docs/Bleistift-Manual.pdf">User Manual</a> ·
  <a href="README.de.md">Deutsch</a>
</p>

![Markdown in the editor with a live preview beside it](docs/screenshots/en/3-preview.png)

## Overview

Bleistift is a native editor for plain text that you often reshape, for notes and documents in Markdown, and just as much for source code. Not an IDE, but a tool for writing.

> “Bleistift” [ˈblaɪ̯ʃtɪft] is the German word for “pencil”.

## Features

- **Text commands:** sort and join lines, remove duplicates, wrap paragraphs, change case, encode and decode, and much more.
- **Markdown:** formatted right in the text, with a preview that follows as you type.
- **Code:** syntax highlighting, outline, code folding, bookmarks and split view.
- **Multiple cursors:** and block selection.
- **Command palette:** every menu command within reach of a few letters.
- **Find and replace:** with regular expressions, a preview, and search across all open documents.
- **Compare and merge:** two texts side by side, taking over differences with a click.
- **Your own scripts:** in any language that runs on the Mac.
- **Nothing gets lost:** windows, tabs and unsaved texts come back, even after a crash.
- **Writing modes:** typewriter, focus and distraction-free.

![Two versions of a file compared side by side](docs/screenshots/en/4-compare.png)

![Swift code with syntax highlighting, line numbers and bookmarks](docs/screenshots/en/1-code.png)

## Requirements

- macOS 15 or later
- English and German

Bleistift is free, with all features included. There are no ads and no subscriptions. The optional in-app purchases are voluntary tips that unlock nothing.

## Privacy

No tracking, no analytics, no data collection. Bleistift itself never connects to the internet; only a voluntary tip goes through the App Store. Your texts and settings stay on your Mac. See the [privacy policy](https://stefanradermacher.com/projects/bleistift/datenschutz).

## Documentation and Support

- [User Manual](docs/Bleistift-Manual.pdf), also available in the app under Help
- [Support](https://stefanradermacher.com/projects/bleistift/support)
- [Report a bug or suggest a feature](https://github.com/stefanradermacher/bleistift/issues) (please do not attach confidential files)

## Building from Source

You need Xcode 27 or later. Open `Bleistift.xcodeproj` and press ⌘R, or build from the command line without installing:

```sh
./build.sh --no-install
```

The app is written to `build/Bleistift.app`. Without `--no-install`, the script also installs it in `/Applications`. No developer account is needed. Details are in the [development documentation](docs/development.md) (in German).

The official prebuilt app is distributed only through the Mac App Store.

## License and Trademarks

The source code is licensed under the [Apache License 2.0](LICENSE). The name “Bleistift”, the app and document icons and the script that draws them are not part of the licensed work; see [TRADEMARKS.md](TRADEMARKS.md) and [NOTICE](NOTICE).

---

**[SR Projects](https://stefanradermacher.com/projects/)** · Small, fast tools. No tracking. No ads. No nonsense.

Also from SR Projects: [Leser](https://github.com/stefanradermacher/leser), a PDF reader, and [Motiv](https://github.com/stefanradermacher/motiv), an image viewer for Mac.
