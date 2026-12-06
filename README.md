<p align="center"><img src="public/toolitykit.svg" width="96" height="96" alt=""></p>

<h1 align="center">Toolitykit</h1>
<p align="center">Free tools that run in your browser</p>

# Overview

Toolitykit is a collection of small, local-only tools for files, images, PDFs, colour, text and code. Every tool runs in your browser. There are no logins, no uploads and no data collection, and most tools work offline once loaded.

It is built with [Ember.js](https://emberjs.com), [Vite](https://vite.dev) and [Crayon CSS](https://github.com/TeriyakiBomb/crayon).

# License

Toolitykit is free software under the GNU Affero General Public License, version 3 or later (see [LICENSE](LICENSE)). It includes MuPDF, which is also AGPL-3.0.

If you host a modified copy for other people to use, you must offer them the complete source of the version you run (AGPL-3.0 section 13). The footer's "Source code" link does this when you set `SOURCE_REPO` in `app/lib/source.ts` to your own repository.

Third-party code, fonts, data and models keep their own licenses; see [NOTICE](NOTICE) and [ACKNOWLEDGEMENTS.md](ACKNOWLEDGEMENTS.md). The same list is on the in-app Licenses page.

# Development

Requires Node.js 20.19 or later.

```bash
npm ci
npm start              # dev server on http://localhost:3000
npm test               # build in development mode and run QUnit
npm run lint           # ESLint, types, templates, styles and Prettier
npm run license-check  # every npm dependency against the allowed licenses
npm run asset-check    # no restricted art, fonts or models in the tree
```

# Hosting

`npm run build:static` writes a static site to `dist/`, with a prerendered page and share card per tool. Set `SITE_ORIGIN` to your public URL first so share cards and canonical links point at it.

`dist/` can be served by any static host. `wrangler.jsonc` deploys it to Cloudflare Workers static assets, and the `Dockerfile` serves it with a small web server. CI deploys previews for pull requests and production from `main` when the `CLOUDFLARE_API_TOKEN` and `CLOUDFLARE_ACCOUNT_ID` secrets are set.

# Included Tools

## Audio & Video (16)

- Audio Atlas
- Audio Extractor
- Audio Normaliser
- Audio Trimmer
- Auto Subtitle
- Frame Extractor
- Screen Recorder
- Subtitle Converter
- Subtitle Studio
- Timecode Calculator
- Video Atlas
- Video Muter
- Video to GIF
- Video Trimmer
- Voice Recorder
- Waveform Generator

## Calculators (7)

- Algebra Calculator
- Base Converter
- Encoding Tools
- Graph Calculator
- Scientific Calculator
- Time Calculator
- Unit Converter

## Colour (11)

- Colour Atlas
- Colour Blindness Simulator
- Colour Converter
- Contrast Checker
- Gradient Generator
- Harmony Generator
- Palette Collection
- Palette Extractor
- Palette Generator
- Pixel Picker
- Tailwind Shade Generator

## Dev Tools (9)

- Cron Builder
- HTTP Status
- JSON Formatter
- JWT Decoder
- Meta Tag Generator
- Regex Tester
- Request Builder
- Tailwind Cheat Sheet
- UUID Generator

## Images & Assets (16)

- Artwork Enhancer
- Background Remover
- Base64 Image Encoder
- Favicon Generator
- Image Clipper
- Image Compressor
- Image Converter
- Image De-skewer
- Image Splitter
- Image Stitcher
- Image Tracer
- Metadata Stripper
- Paste Image
- Placeholder Generator
- Substrata
- SVG Optimiser

## Other Tools (5)

- Barcode Generator
- Cipher Decoder
- Password Generator
- QR Generator
- Text Scratchpad

## PDF (6)

- Images to PDF
- PDF Compressor
- PDF Organiser
- PDF Page Numbers
- PDF Preflight
- PDF Rotate & Crop

## Print & Production (2)

- Print Imposer
- Zine Imposer

## Social Media (4)

- Matte Generator
- Seamless Scroll Generator
- Social Media Cropper
- Watermarker

## Turbo-nerd Shit (5)

- Braille Converter
- IPA Transcription
- Morse Code
- NATO Phonetic
- Shavian Transliterator

## Typography & Text (11)

- Document Converter
- Font File Explorer
- Glyph Browser
- Large Type
- Line Height Calculator
- Paper Sizes
- PX to REM
- Text Diff
- Text Editor
- Typography Calculator
- Word Counter
