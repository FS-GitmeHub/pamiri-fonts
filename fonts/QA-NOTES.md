# QA notes — reviewed exception

| File | Letters | Whose glyph | Verdict |
|---|---|---|---|
| Pomeri Serif Italic | ě, ǐ — caron slightly off the strict centring limit | original Noto Serif Italic design, unchanged | accepted (designer's italic accent placement) |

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
Pomeri Sans shows f̌ow x̌ac ǧāc daȥƶ zoǧnül with clean accents, and Ctrl+I gives the real italic.
