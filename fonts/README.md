# Pomeri Fonts 1.2.1

80 font families, 266 font files, each extended with the complete New Pamiri alphabet: the 43
letters of the Shughni–Rushani–Sarikoli group and every extra letter of the other Pamiri languages
(Ṭ Ḍ Č̣ J̣ Ṣ Ẓ Ḷ Ṛ Ķ Ģ Ń and the Yazghulami ring letters K̊ G̊ Q̊ X̊ X̌̊ Ǧ̊), capital and small.

New Pamiri alphabet by Faromuz Saidoshurov.

## Start here

- **Same widths as Microsoft/Apple fonts** (switch a document's font and pages do not reflow):
  Pomeri Metric Sans = Arial, Pomeri Metric Serif = Times New Roman, Pomeri Metric Mono = Courier New,
  Pomeri Office Sans = Calibri, Pomeri Office Serif = Cambria.
- **Everyday text:** Pomeri Sans, Pomeri Serif, Pomeri Book (Charis SIL with f̌ fixed).
- **Everything else:** 72 more families — sans, serif, display, handwriting and monospaced
  (see the table and Pomeri Fonts Specimen.pdf).

## Install

- **Windows:** double-click `Install/Install-Windows.bat` (all 266 fonts, no administrator rights needed).
  Or select .ttf files in `Desktop` → right-click → *Install for all users*.
- **macOS:** double-click `Install/install-macos.command`, or double-click a .ttf → *Install Font*.
- **Linux:** run `bash Install/install-linux.sh`, or copy .ttf files to `~/.local/share/fonts/` and run `fc-cache -f`.
- **Websites:** use the .woff2 files with `@font-face`, e.g.
  `@font-face { font-family: "Pomeri Sans"; src: url("PomeriSans-Regular.woff2") format("woff2"); }`
- **Phones:** install fonts inside apps (Pomeri Klāv, the web typing page) or use them on websites.

## How the letters work

Letters with their own Unicode character (Ā Č Ǧ Ŧ Ƶ Ȥ Ǐ Ṭ Ķ …) are ordinary characters. F̌ X̌ J̣ Č̣ and
the ring letters are typed as letter + combining mark (U+030C, U+0323, U+030A); every font joins each
pair into one finished letter (OpenType ccmp), while search and spell-check still see standard
Unicode. ʼ is U+02BC.

## What was changed, and what was not

Only new letters were added. Checked for every file: every original glyph outline and width is
byte-identical to the original font, and English, Russian and Tajik text shapes exactly as before
(except that letters a font lacked are now real letters). New letters reuse the font's own accents,
spacing and kerning. Letters listed under *built from parts* did not exist in the original font and
were assembled from its own shapes (Ƶ ƶ = Z + bar, Ȥ ȥ = Z + hook, Ŧ ŧ = T + bar); they are correct and
readable but were not drawn by the original designer.

## Licence and names

Every family is a Modified Version of a font under the SIL Open Font License 1.1 and is released under
the same licence (OFL.txt in each folder, with the original copyright). Fonts are not endorsed by
their original authors. Families whose originals carry a trademark notice or a Reserved Font Name were
renamed (Pomeri Sans, Pomeri Grotesk, Pomeri Book…) or are not included.

## Test results

**265 of 266 files pass every check** (all 119 Pamiri letter forms, V-shaped carons, accents
clear of letters, browser sanitiser for TTF and WOFF2, originals untouched). See QA-NOTES.md for the
one reviewed exception. *Cut-off warning:* in old Windows programs that draw with GDI, the tops/bottoms
of these tall letters may be clipped; line spacing was deliberately not changed. Modern apps are not affected.

| Family | Based on | Kind | Files | Pass | Built from parts | Cut-off warning |
|---|---|---|---|---|---|---|
| Pomeri Metric Mono | Cousine | same widths as Courier New | 4 | 4/4 | — | — |
| Pomeri Metric Sans | Arimo | same widths as Arial / Helvetica | 4 | 4/4 | — | — |
| Pomeri Metric Serif | Tinos | same widths as Times New Roman | 4 | 4/4 | — | G̊ Q̊ X̌̊ f̌ g g̊ j̣ k̊ x̌̊ Ģ ģ Ķ ķ Ǐ Ǧ̊ ǧ ǧ̊ |
| Pomeri Office Sans | Carlito | same widths as Calibri | 4 | 4/4 | — | X̌̊ j̣ Ǧ̊ |
| Pomeri Office Serif | Caladea | same widths as Cambria | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Albert Sans Pomeri | Albert Sans | sans | 4 | 4/4 | Ŧ ŧ Ƶ ƶ Ȥ ȥ | — |
| Alegreya Sans Pomeri | Alegreya Sans | sans | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Anton Pomeri | Anton | display | 1 | 1/1 | Ȥ ȥ | — |
| Archivo Black Pomeri | Archivo Black | sans | 1 | 1/1 | Ƶ ƶ Ȥ ȥ | X̌̊ j̣ Ǧ̊ ǧ̊ |
| Atkinson Hyperlegible Pomeri | Atkinson Hyperlegible | sans | 4 | 4/4 | Ŧ ŧ Ƶ ƶ Ȥ ȥ | — |
| Barlow Condensed Pomeri | Barlow Condensed | sans | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Barlow Pomeri | Barlow | sans | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Barlow Semi Condensed Pomeri | Barlow Semi Condensed | sans | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Baskervville Pomeri | Baskervville | serif | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Be Vietnam Pro Pomeri | Be Vietnam Pro | sans | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Bodoni Moda Pomeri | Bodoni Moda | serif | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Bricolage Grotesque Pomeri | Bricolage Grotesque | sans | 2 | 2/2 | Ŧ ŧ Ƶ ƶ Ȥ ȥ | — |
| Caveat Pomeri | Caveat | handwriting | 2 | 2/2 | Ƶ ƶ Ȥ ȥ | — |
| Cinzel Pomeri | Cinzel | serif | 2 | 2/2 | Ƶ ƶ Ȥ ȥ | — |
| Cormorant Garamond Pomeri | Cormorant Garamond | serif | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Cormorant Pomeri | Cormorant | serif | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Courier Prime Pomeri | Courier Prime | monospaced | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Crimson Pro Pomeri | Crimson Pro | book serif | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| DM Mono Pomeri | DM Mono | monospaced | 2 | 2/2 | Ŧ ŧ Ƶ ƶ Ȥ ȥ | X̌̊ j̣ Ǧ̊ |
| DM Sans Pomeri | DM Sans | sans | 4 | 4/4 | Ŧ ŧ Ƶ ƶ Ȥ ȥ | — |
| EB Garamond Pomeri | EB Garamond | book serif (Garamond) | 4 | 4/4 | — | — |
| Epilogue Pomeri | Epilogue | sans | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Exo 2 Pomeri | Exo 2 | sans | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Exo Pomeri | Exo | sans | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Figtree Pomeri | Figtree | sans | 4 | 4/4 | Ŧ ŧ Ƶ ƶ Ȥ ȥ | — |
| Fraunces Pomeri | Fraunces | serif | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Fredoka Pomeri | Fredoka | sans | 2 | 2/2 | Ŧ ŧ Ƶ ƶ Ȥ ȥ | — |
| Geist Mono Pomeri | Geist Mono | monospaced | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Geist Pomeri | Geist | sans | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Geologica Pomeri | Geologica | sans | 2 | 2/2 | Ƶ ƶ Ȥ ȥ | — |
| Great Vibes Pomeri | Great Vibes | handwriting | 1 | 1/1 | Ȥ ȥ | — |
| Hanken Grotesk Pomeri | Hanken Grotesk | sans | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Inconsolata Pomeri | Inconsolata | sans | 2 | 2/2 | Ƶ ƶ Ȥ ȥ | — |
| Indie Flower Pomeri | Indie Flower | handwriting | 1 | 1/1 | Ƶ ƶ Ȥ ȥ | — |
| Instrument Sans Pomeri | Instrument Sans | sans | 4 | 4/4 | Ŧ ŧ Ƶ ƶ Ȥ ȥ | — |
| Instrument Serif Pomeri | Instrument Serif | serif | 2 | 2/2 | Ŧ ŧ Ƶ ƶ Ȥ ȥ | — |
| Jost Pomeri | Jost | sans | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Manrope Pomeri | Manrope | sans | 2 | 2/2 | Ƶ ƶ Ȥ ȥ | — |
| Montserrat Alternates Pomeri | Montserrat Alternates | sans | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Montserrat Pomeri | Montserrat | geometric display sans | 4 | 4/4 | Ȥ ȥ | — |
| Mulish Pomeri | Mulish | sans | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Nunito Pomeri | Nunito | rounded sans | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Nunito Sans Pomeri | Nunito Sans | sans | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Onest Pomeri | Onest | sans | 2 | 2/2 | Ƶ ƶ Ȥ ȥ | — |
| Oswald Pomeri | Oswald | sans | 2 | 2/2 | Ƶ ƶ Ȥ ȥ | — |
| Outfit Pomeri | Outfit | sans | 2 | 2/2 | Ŧ ŧ Ƶ ƶ Ȥ ȥ | — |
| Pacifico Pomeri | Pacifico | handwriting | 1 | 1/1 | Ƶ ƶ Ȥ ȥ | — |
| Patrick Hand Pomeri | Patrick Hand | handwriting | 1 | 1/1 | Ƶ ƶ Ȥ ȥ | j̣ |
| Plus Jakarta Sans Pomeri | Plus Jakarta Sans | sans | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Pomeri Book | Charis SIL | book serif (Charis SIL with f̌ fixed) | 4 | 4/4 | — | — |
| Pomeri Grotesk | Roboto | Android/web sans | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | X̌̊ f̌ j̣ k̊ x̌̊ Ģ Ǧ̊ ǧ̊ |
| Pomeri Grotesk Mono | Roboto Mono | code | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | X̌̊ j̣ Ǧ̊ |
| Pomeri Humanist | Open Sans | web/UI sans | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Pomeri Interface | Inter | screen UI sans | 4 | 4/4 | — | — |
| Pomeri Sans | Noto Sans | general-purpose sans | 4 | 4/4 | — | — |
| Pomeri Sans Mono | Noto Sans Mono | monospaced | 2 | 2/2 | — | — |
| Pomeri Serif | Noto Serif | general-purpose serif | 4 | 3/4 | — | — |
| Pomeri Text Sans | Fira Sans | humanist sans | 4 | 4/4 | — | — |
| Public Sans Pomeri | Public Sans | sans | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Red Hat Display Pomeri | Red Hat Display | sans | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Red Hat Text Pomeri | Red Hat Text | sans | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Rethink Sans Pomeri | Rethink Sans | sans | 4 | 4/4 | Ŧ ŧ Ƶ ƶ Ȥ ȥ | — |
| Rubik Pomeri | Rubik | sans | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Schibsted Grotesk Pomeri | Schibsted Grotesk | sans | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Smooch Sans Pomeri | Smooch Sans | sans | 2 | 2/2 | Ƶ ƶ Ȥ ȥ | — |
| Sofia Sans Pomeri | Sofia Sans | sans | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Sora Pomeri | Sora | sans | 2 | 2/2 | Ƶ ƶ Ȥ ȥ | — |
| Space Grotesk Pomeri | Space Grotesk | sans | 2 | 2/2 | Ƶ ƶ Ȥ ȥ | — |
| Space Mono Pomeri | Space Mono | monospaced | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Syne Pomeri | Syne | display | 2 | 2/2 | Ƶ ƶ Ȥ ȥ | — |
| Titillium Web Pomeri | Titillium Web | sans | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | X̌̊ j̣ |
| Unbounded Pomeri | Unbounded | sans | 2 | 2/2 | Ȥ ȥ | — |
| Urbanist Pomeri | Urbanist | sans | 4 | 4/4 | Ŧ ŧ Ƶ ƶ Ȥ ȥ | — |
| Vollkorn Pomeri | Vollkorn | serif | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Work Sans Pomeri | Work Sans | grotesque sans | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |

## Not included in this release

- **Trademark notice in the original (can be added under new names you choose):** Google Sans, Roboto Condensed, Archivo, JetBrains Mono, Bebas Neue, Saira, Black Ops One, Google Sans Flex, Karla, Fjalla One, Inter Tight, Roboto Flex, Libre Franklin, Newsreader, Dosis, Cabin, Bungee, Overpass, Crimson Text, Slabo 27px, Faustina, Questrial, Archivo Narrow, Asap, Zilla Slab, Spectral, League Spartan, Google Sans Code, Literata, Playfair, Roboto Serif, Fira Code, Andada Pro, Golos Text, Alata, Fira Sans Condensed, Chivo
- **Reserved Font Name (licence forbids the original name on a modified font):** Lato, Lora, Merriweather, PT Sans, Source Sans 3, Source Serif 4, Raleway, Playfair Display, Libre Baskerville
- **Not yet processed:** about 1045 less-used Google Fonts families that pass the first licence checks (trademark check pending); they can be run through the same pipeline on request
