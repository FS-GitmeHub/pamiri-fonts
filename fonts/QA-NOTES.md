Font names follow version 1.5; where a note is older, the original font is given in brackets (see CHANGELOG.md for the name history).

# QA notes — reviewed exception

| File | Letters | Whose glyph | Verdict |
|---|---|---|---|
| Kharagh Italic (Noto Serif Italic) | ě, ǐ — caron slightly off the strict centring limit | original Noto Serif Italic design, unchanged | accepted (designer's italic accent placement) |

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
Rankul (Noto Sans; then called Pomeri Sans) shows f̌ow x̌ac ǧāc daȥƶ zoǧnül with clean accents, and Ctrl+I gives the real italic.

## Real-platform tests (1.3, 23 Dec 2026, GitHub Actions)
| System | Text engine | Install | Result |
|---|---|---|---|
| Windows Server 2025 | WPF / DirectWrite | install-windows.ps1: 342 files registered, 100 families listed | 342/342 fonts, 40698/40698 letter forms |
| macOS | CoreText | install-macos.command: 342 installed | 342/342 fonts, 40698/40698 letter forms |
| Ubuntu Linux | HarfBuzz + FreeType | install-linux.sh | 342/342 fonts, 40698/40698 letter forms |
| Chrome (device test page) | Skia + HarfBuzz | web fonts | 342/342 fonts |

Accent gap: every accent in the 76 new fonts keeps at least 2.25% of the font size clear of its letter.
Windows' modern font list also files Wanj Condensed (Roboto Condensed) and Suchon Condensed (Fira Sans Condensed) under
"Wanj" / "Suchon" as a width; Word still lists them under their full names.

## Real-platform tests (1.4, 23 Dec 2026, GitHub Actions)
| System | Text engine | Install | Result |
|---|---|---|---|
| Windows Server 2025 | WPF / DirectWrite | install-windows.ps1: 346 of 346 files registered, 101 of 101 families listed | 346/346 fonts, 41174/41174 letter forms |
| macOS | CoreText | install-macos.command: 346 of 346 files installed | 346/346 fonts, 41174/41174 letter forms |
| Ubuntu Linux | HarfBuzz + FreeType | install-linux.sh | 346/346 fonts, 41174/41174 letter forms |
| Chrome (device test page) | Skia + HarfBuzz | web fonts | 346/346 fonts |

Kharagh (new): all 4 styles pass; every accent keeps at least 2% of the font size clear of its letter.
Renamed families: only their names changed; the letters are byte-for-byte the same shapes as in 1.3.


## Real-platform tests (1.5, 23 Dec 2026, GitHub Actions, commit 0f290fe)
| System | Text engine | Install | Result |
|---|---|---|---|
| Windows Server 2025 | WPF / DirectWrite | install-windows.ps1: 346 of 346 files registered, 101 of 101 families listed | 346/346 fonts, 41174/41174 letter forms |
| macOS | CoreText | install-macos.command: 346 of 346 files installed | 346/346 fonts, 41174/41174 letter forms |
| Ubuntu Linux | HarfBuzz + FreeType | install-linux.sh | 346/346 fonts, 41174/41174 letter forms |
| Chrome (device test page) | Skia + HarfBuzz | web fonts | 346/346 fonts |

1.5 only renames families (1 Pamiri … 10 Bartang, then Tajikistan / Sarikol / Afghanistan names in turn). Letter shapes are unchanged from 1.4.
Windows note (not a problem): its modern font list groups "Wanj Condensed", "Suchon Condensed" and "Zarafshat (Semi) Condensed" under their main family; the classic names still work in Word.
