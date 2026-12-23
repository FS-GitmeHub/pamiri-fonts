Font names below are those of 1.4 (see CHANGELOG.md for the old names).

# QA notes — reviewed exception

| File | Letters | Whose glyph | Verdict |
|---|---|---|---|
| Wanj Italic | ě, ǐ — caron slightly off the strict centring limit | original Noto Serif Italic design, unchanged | accepted (designer's italic accent placement) |

Every other file passes every check. Handwriting families (hand-drawn carons) are judged on accent
presence, clearance and two-armed V shape; their exact symmetry is left to visual review in the specimen.

## Real-platform tests (1.2.1, 18 Dec 2026, GitHub Actions)
| System | Text engine | Install | Result |
|---|---|---|---|
| Windows Server 2025 | WPF / DirectWrite | install-windows.ps1: 266 files registered, 80 families listed | 266/266 fonts, 31654/31654 letter forms |
| macOS | CoreText | install-macos.command: 266 installed | 266/266 fonts, 31654/31654 letter forms |
| Ubuntu Linux | HarfBuzz + FreeType | install-linux.sh | 266/266 fonts, 31654/31654 letter forms |

Note for Windows: its modern font list files Barlow Condensed / Semi Condensed Pomeri under "Barlow Pomeri"
(as a width) and Archivo Black Pomeri under "Archivo Pomeri" (as a weight), exactly as with the original
Google Fonts. Word and other programs still list them under their full names.

User check (23 Dec 2026, FS, own Windows PC): install-windows.ps1 installed the fonts; in Microsoft Word,
Darwoz shows f̌ow x̌ac ǧāc daȥƶ zoǧnül with clean accents, and Ctrl+I gives the real italic.

## Real-platform tests (1.3, 23 Dec 2026, GitHub Actions)
| System | Text engine | Install | Result |
|---|---|---|---|
| Windows Server 2025 | WPF / DirectWrite | install-windows.ps1: 342 files registered, 100 families listed | 342/342 fonts, 40698/40698 letter forms |
| macOS | CoreText | install-macos.command: 342 installed | 342/342 fonts, 40698/40698 letter forms |
| Ubuntu Linux | HarfBuzz + FreeType | install-linux.sh | 342/342 fonts, 40698/40698 letter forms |
| Chrome (device test page) | Skia + HarfBuzz | web fonts | 342/342 fonts |

Accent gap: every accent in the 76 new fonts keeps at least 2.25% of the font size clear of its letter.
Windows' modern font list also files Murgab Condensed and Bartang Condensed under
"Murgab" / "Bartang" as a width; Word still lists them under their full names.

