# Changelog

## 1.5 - 23 Dec 2026
- Names follow usage: number 1 is the most widely used font. The first ten: 1 Pamiri (Times New Roman widths),
  2 Shughnan (Arial), 3 Rushan (Calibri), 4 Iskashim (Cambria), 5 Wakhan (Courier New), 6 Sariqol (Palatino
  Linotype look-alike), 7 Wanj (Roboto), 8 Darwoz (Open Sans), 9 Murghob (Inter), 10 Bartang (Montserrat).
- From number 11 on, names rotate: a place in Tajikistan, a place in Sarikol, a place in Afghanistan
  (66 families in all). Sister fonts take the main name (Wanj Condensed, Wanj Mono, Bartang Alternates…).
- Several names moved to other fonts (for example Wanj was Noto Serif and is now Roboto). The 18 least-used
  families keep a "Pomeri" name; Charis SIL is Pomeri Book again.
- The installers remove every font installed under a name that is no longer in the package (90 old names).
- New: Install/Uninstall-Windows.bat removes all Pomeri fonts of every version, also those installed by hand for all users.
- Letters unchanged; 101 families / 346 fonts.

## 1.4 - 23 Dec 2026
- The 12 most-used families are named after places in the Pamir: Pomeri (Times New Roman widths, was
  Pomeri Metric Serif), Shughnan (Arial, was Pomeri Metric Sans), Rushan (Calibri, was Pomeri Office Sans),
  Wakhan (Cambria, was Pomeri Office Serif), Ishkashim (Courier New, was Pomeri Metric Mono), Darwoz (was
  Pomeri Sans), Wanj (was Pomeri Serif), Murgab (was Pomeri Grotesk), Shokhdara (was Pomeri Humanist),
  Ghund (was Pomeri Interface), Porshinev (was Pomeri Book), Tusyan (was Pomeri Warm Sans); with Darwoz Mono,
  Murgab Mono, Murgab Condensed and Ghund Tight. Eight more: Bartang and Bartang Condensed (was Pomeri Text
  Sans), Sarez (was Pomeri Elegant Sans), Lal (was Pomeri Plain Sans), Shohi Tirandoz (was Pomeri Display Serif),
  Wanqala (was Pomeri Screen Serif), Darmorakht (was Pomeri Story Serif), Suchon (was Pomeri Civic Sans),
  Bachor (was Pomeri Civic Serif). The letters are unchanged.
- New: Kharagh, a Palatino Linotype look-alike (from URW's P052, with Russian and Tajik letters), 4 styles.
  Licence: GNU AGPL v3 with font exception (documents are not affected).
- The installers remove fonts installed under the old names, so they don't appear twice.
- 101 families / 346 fonts.

## 1.3 - 23 Dec 2026
- 100 families / 342 fonts (was 80 / 266). Added 20 of the most-used Google Fonts families that cover
  Cyrillic, under new names because their licences or trademark notices don't allow the original name
  on a changed font: Pomeri Warm Sans (Lato), Pomeri Grotesk Condensed (Roboto Condensed), Pomeri Display
  Serif (Playfair Display), Pomeri Elegant Sans (Raleway), Pomeri Screen Serif (Merriweather), Pomeri Story
  Serif (Lora), Pomeri Dev Mono (JetBrains Mono), Pomeri Civic Sans and Serif (PT Sans, PT Serif), Pomeri
  Plain Sans and Serif (Source Sans 3, Source Serif 4), Pomeri Interface Tight (Inter Tight), Pomeri Gothic
  (Libre Franklin), Pomeri Highway Sans (Overpass), Pomeri Reading Serif (Spectral), Pomeri Novel Serif
  (Literata), Pomeri Modern Serif (Roboto Serif), Pomeri Voice Sans (Golos Text), Pomeri Text Sans Condensed
  (Fira Sans Condensed), Pomeri Code (Fira Code). All 76 new files pass every check; every accent keeps at
  least 2% of the font size clear of its letter.
- Old Mac name records that still showed the original names were removed (new fonts, and Montserrat
  Alternates Pomeri Bold Italic, Barlow Semi Condensed Pomeri Bold Italic, Patrick Hand Pomeri).
- Latin-only families were left out (Tajik and Russian would fall back to another font): Poppins, Kanit,
  Archivo, Bebas Neue, Quicksand, Karla, Josefin Sans, and the look-alikes of Georgia, Segoe UI and Palatino.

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
