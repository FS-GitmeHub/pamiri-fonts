# Pomeri Fonts 1.4

101 font families, 346 font files, each extended with the complete New Pamiri alphabet: the 43
letters of the Shughni–Rushani–Sarikoli group and every extra letter of the other Pamiri languages
(Ṭ Ḍ Č̣ J̣ Ṣ Ẓ Ḷ Ṛ Ķ Ģ Ń and the Yazghulami ring letters K̊ G̊ Q̊ X̊ X̌̊ Ǧ̊), capital and small.

New Pamiri alphabet by Faromuz Saidoshurov.

## Start here

The most-used fonts are named after places in the Pamir:

| Font | Same look and widths as / based on | Use for |
|---|---|---|
| **Pomeri** | Times New Roman (same widths) | documents, official letters |
| **Shughnan** | Arial (same widths) | documents, forms |
| **Rushan** | Calibri, Word's default (same widths) | everyday Word documents |
| **Wakhan** | Cambria (same widths) | reports, headings |
| **Ishkashim** | Courier New (same widths) | typewriter text, tables |
| **Kharagh** | Palatino Linotype look-alike | books, invitations |
| **Darwoz** / **Darwoz Mono** | Noto Sans | general text, screens |
| **Wanj** | Noto Serif | books, long reading |
| **Murgab** / **Murgab Condensed** / **Murgab Mono** | Roboto (Android's font) | phones, apps, websites |
| **Shokhdara** | Open Sans | websites, presentations |
| **Ghund** / **Ghund Tight** | Inter | screens, apps |
| **Porshinev** | Charis SIL | learning materials, dictionaries |
| **Tusyan** | Lato | presentations, posters |
| **Bartang** / **Bartang Condensed** | Fira Sans | signs, screens, tables |
| **Sarez** | Raleway | headings, posters |
| **Lal** | Source Sans 3 | documents, interfaces |
| **Shohi Tirandoz** | Playfair Display | titles, invitations |
| **Wanqala** | Merriweather | long reading on screen |
| **Darmorakht** | Lora | books, stories |
| **Suchon** | PT Sans | documents, signage (made for Cyrillic) |
| **Bachor** | PT Serif | documents, books (made for Cyrillic) |

Switch a Times New Roman, Arial, Calibri, Cambria or Courier New document to Pomeri, Shughnan, Rushan,
Wakhan or Ishkashim and the pages keep the same line breaks.

Other fonts under new names: Source Serif 4 = Pomeri Plain Serif, Fira Code = Pomeri Code, JetBrains Mono = Pomeri Dev Mono,
Libre Franklin = Pomeri Gothic, Literata = Pomeri Novel Serif (full list in the table below).

## Install

- **Windows:** double-click `Install/Install-Windows.bat` (all 346 fonts, no administrator rights needed).
  Or select .ttf files in `Desktop` → right-click → *Install for all users*.
- **macOS:** double-click `Install/install-macos.command`, or double-click a .ttf → *Install Font*.
- **Linux:** run `bash Install/install-linux.sh`, or copy .ttf files to `~/.local/share/fonts/` and run `fc-cache -f`.
- **Websites:** use the .woff2 files with `@font-face`, e.g.
  `@font-face { font-family: "Darwoz"; src: url("Darwoz-Regular.woff2") format("woff2"); }`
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
renamed (Darwoz, Murgab, Porshinev…) or are not included.

**Kharagh** is the exception: it is a Modified Version of URW's P052 and keeps P052's licence, the GNU
Affero General Public License v3 with a font exception (LICENSE.txt in its folder). Documents that use it are
not affected; a changed version of the font itself must be shared under the same licence.

## Test results

**345 of 346 files pass every check** (all 119 Pamiri letter forms, V-shaped carons, accents
clear of letters, browser sanitiser for TTF and WOFF2, originals untouched). See QA-NOTES.md for the
one reviewed exception. *Cut-off warning:* in old Windows programs that draw with GDI, the tops/bottoms
of these tall letters may be clipped; line spacing was deliberately not changed. Modern apps are not affected.

| Family | Based on | Kind | Files | Pass | Built from parts | Cut-off warning |
|---|---|---|---|---|---|---|
| Pomeri | Tinos | same widths as Times New Roman | 4 | 4/4 | — | G̊ Q̊ X̌̊ f̌ g g̊ j̣ k̊ x̌̊ Ģ ģ Ķ ķ Ǐ Ǧ̊ ǧ ǧ̊ |
| Shughnan | Arimo | same widths as Arial / Helvetica | 4 | 4/4 | — | — |
| Rushan | Carlito | same widths as Calibri | 4 | 4/4 | — | X̌̊ j̣ Ǧ̊ |
| Wakhan | Caladea | same widths as Cambria | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Ishkashim | Cousine | same widths as Courier New | 4 | 4/4 | — | — |
| Kharagh | P052 (URW++) | book serif, Palatino Linotype look-alike | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | J̣ X̌̊ f̌ j̣ k̊ Ģ Ķ ķ Ǧ̊ |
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
| Darwoz | Noto Sans | general-purpose sans | 4 | 4/4 | — | — |
| Darwoz Mono | Noto Sans Mono | monospaced | 2 | 2/2 | — | — |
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
| Ghund | Inter | screen UI sans | 4 | 4/4 | — | — |
| Ghund Tight | Inter Tight | tight sans (from Inter Tight) | 4 | 4/4 | — | — |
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
| Murgab | Roboto | Android/web sans | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | X̌̊ f̌ j̣ k̊ x̌̊ Ģ Ǧ̊ ǧ̊ |
| Murgab Condensed | Roboto Condensed | condensed sans (from Roboto Condensed) | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | X̌̊ f̌ j̣ k̊ x̌̊ Ģ Ǧ̊ ǧ̊ |
| Murgab Mono | Roboto Mono | code | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | X̌̊ j̣ Ǧ̊ |
| Nunito Pomeri | Nunito | rounded sans | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Nunito Sans Pomeri | Nunito Sans | sans | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Onest Pomeri | Onest | sans | 2 | 2/2 | Ƶ ƶ Ȥ ȥ | — |
| Oswald Pomeri | Oswald | sans | 2 | 2/2 | Ƶ ƶ Ȥ ȥ | — |
| Outfit Pomeri | Outfit | sans | 2 | 2/2 | Ŧ ŧ Ƶ ƶ Ȥ ȥ | — |
| Pacifico Pomeri | Pacifico | handwriting | 1 | 1/1 | Ƶ ƶ Ȥ ȥ | — |
| Patrick Hand Pomeri | Patrick Hand | handwriting | 1 | 1/1 | Ƶ ƶ Ȥ ȥ | j̣ |
| Plus Jakarta Sans Pomeri | Plus Jakarta Sans | sans | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Suchon | PT Sans | sans (from PT Sans) | 4 | 4/4 | Ŧ ŧ Ƶ ƶ Ȥ ȥ | X̌̊ j̣ Ǧ̊ |
| Bachor | PT Serif | serif (from PT Serif) | 4 | 4/4 | Ŧ ŧ Ƶ ƶ Ȥ ȥ | J̣ X̌̊ j̣ Ǧ̊ ǧ̊ ȥ |
| Pomeri Code | Fira Code | monospaced for code (from Fira Code) | 2 | 2/2 | Ƶ ƶ Ȥ ȥ | — |
| Pomeri Dev Mono | JetBrains Mono | monospaced (from JetBrains Mono) | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Shohi Tirandoz | Playfair Display | display serif (from Playfair Display) | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Sarez | Raleway | elegant sans (from Raleway) | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Pomeri Gothic | Libre Franklin | gothic sans (from Libre Franklin) | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Pomeri Highway Sans | Overpass | signage sans (from Overpass) | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Pomeri Modern Serif | Roboto Serif | serif (from Roboto Serif) | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Pomeri Novel Serif | Literata | book serif (from Literata) | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Lal | Source Sans 3 | sans (from Source Sans 3) | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Pomeri Plain Serif | Source Serif 4 | serif (from Source Serif 4) | 4 | 4/4 | Ŧ ŧ Ƶ ƶ Ȥ ȥ | — |
| Pomeri Reading Serif | Spectral | reading serif (from Spectral) | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Wanqala | Merriweather | serif for screens (from Merriweather) | 4 | 4/4 | Ȥ ȥ | — |
| Darmorakht | Lora | book serif (from Lora) | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Bartang | Fira Sans | humanist sans | 4 | 4/4 | — | — |
| Bartang Condensed | Fira Sans Condensed | condensed sans (from Fira Sans Condensed) | 4 | 4/4 | — | — |
| Pomeri Voice Sans | Golos Text | sans (from Golos Text) | 2 | 2/2 | Ŧ ŧ Ƶ ƶ Ȥ ȥ | — |
| Porshinev | Charis SIL | book serif (Charis SIL with f̌ fixed) | 4 | 4/4 | — | — |
| Public Sans Pomeri | Public Sans | sans | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Red Hat Display Pomeri | Red Hat Display | sans | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Red Hat Text Pomeri | Red Hat Text | sans | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Rethink Sans Pomeri | Rethink Sans | sans | 4 | 4/4 | Ŧ ŧ Ƶ ƶ Ȥ ȥ | — |
| Rubik Pomeri | Rubik | sans | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Schibsted Grotesk Pomeri | Schibsted Grotesk | sans | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Shokhdara | Open Sans | web/UI sans | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Smooch Sans Pomeri | Smooch Sans | sans | 2 | 2/2 | Ƶ ƶ Ȥ ȥ | — |
| Sofia Sans Pomeri | Sofia Sans | sans | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Sora Pomeri | Sora | sans | 2 | 2/2 | Ƶ ƶ Ȥ ȥ | — |
| Space Grotesk Pomeri | Space Grotesk | sans | 2 | 2/2 | Ƶ ƶ Ȥ ȥ | — |
| Space Mono Pomeri | Space Mono | monospaced | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Syne Pomeri | Syne | display | 2 | 2/2 | Ƶ ƶ Ȥ ȥ | — |
| Titillium Web Pomeri | Titillium Web | sans | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | X̌̊ j̣ |
| Tusyan | Lato | humanist sans (from Lato) | 4 | 4/4 | — | — |
| Unbounded Pomeri | Unbounded | sans | 2 | 2/2 | Ȥ ȥ | — |
| Urbanist Pomeri | Urbanist | sans | 4 | 4/4 | Ŧ ŧ Ƶ ƶ Ȥ ȥ | — |
| Vollkorn Pomeri | Vollkorn | serif | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |
| Wanj | Noto Serif | general-purpose serif | 4 | 3/4 | — | — |
| Work Sans Pomeri | Work Sans | grotesque sans | 4 | 4/4 | Ƶ ƶ Ȥ ȥ | — |

## Not included in this release

- **No Cyrillic in the original (Tajik and Russian would fall back to another font):** Poppins, Kanit, Archivo, Bebas Neue, Quicksand, Karla, Josefin Sans; also the look-alikes Gelasio (Georgia) and Selawik (Segoe UI)

- **Trademark notice in the original (can be added under new names you choose):** Google Sans, Archivo, Bebas Neue, Saira, Black Ops One, Google Sans Flex, Karla, Fjalla One, Roboto Flex, Newsreader, Dosis, Cabin, Bungee, Crimson Text, Slabo 27px, Faustina, Questrial, Archivo Narrow, Asap, Zilla Slab, League Spartan, Google Sans Code, Playfair, Andada Pro, Alata, Chivo
- **Reserved Font Name (licence forbids the original name on a modified font):** Libre Baskerville
- **Not yet processed:** about 1045 less-used Google Fonts families that pass the first licence checks (trademark check pending); they can be run through the same pipeline on request
