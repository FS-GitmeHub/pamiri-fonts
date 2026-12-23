# Changelog

## 1.2.1 - 18 Dec 2026
- Tested on real Windows (Windows Server 2025, WPF/DirectWrite) and macOS (CoreText) on GitHub,
  plus Linux (HarfBuzz/FreeType).
- Install/Install-Windows.bat added: double-click to install all fonts on Windows; the window stays open to show the result.
- Windows installer fixed: it stopped after the first font. It now registers all 266 fonts the way
  Windows does and makes them available at once (verified: 266 files registered, 80 families listed).
- Accent gaps: every accent now keeps at least 2% of the font size clear of its letter, so it stays
  separate even with macOS's heavier rendering. Fixed in 6 fonts (version string "Pomeri 1.2.1"):
  f̌ in Bricolage Grotesque Regular/Bold and Cormorant Garamond Regular/Bold (ours);
  Č Š Ģ in Caveat Bold and Ģ in Inconsolata Bold (original designers' glyphs, accent moved by
  1.2-1.6% of the font size; documented change to the originals).

## 1.2 - 17 Dec 2026
- Product release: Desktop (TTF) and Web (WOFF2 + pomeri-fonts.css) folders, install scripts for
  Windows, macOS and Linux, SHA256 checksums. Font version strings set to "Pomeri 1.2". No glyph changes.

## 1.1 - 17 Dec 2026
- 80 families / 266 fonts (was 18 / 70). Added 61 popular Google Fonts families and Pomeri Book
  (Charis SIL with the f̌ caron no longer touching the f).
- Accent height taken from each font's own Č Š Ž Ě; f̌ centred on the top of f; ǐ placed at the
  font's own i-dot; italic slant compensation; Ŧ ŧ built when missing.

## 1.0 - 17 Dec 2026
- First release: 18 families / 70 fonts with the complete New Pamiri alphabet (119 letter forms).
