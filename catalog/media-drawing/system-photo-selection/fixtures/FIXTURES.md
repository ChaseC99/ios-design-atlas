# Photo-picker fixtures

Three original geometric landscape illustrations created for iOS Design Atlas: a harbor, a forest path, and mountains beside a lake. They share a muted teal, coral, and cream palette and contain no external images, real people, trademarks, or location metadata.

`GenerateFixtures.swift` draws the 1200 × 1600 sRGB PNGs with Core Graphics on macOS. It uses fixed coordinates and colors without randomness, fonts, or timestamps. Regenerate them from this directory:

```sh
swift GenerateFixtures.swift
```

Seed these files into the Photos library of an Atlas-owned test simulator before photographing the native single-selection and ordered-multiselection interfaces. A selected-result capture must come from actually choosing these items in PhotosPicker and loading its returned items; the app does not inject mock selection results.

Copy the originals to a temporary directory before calling `simctl addmedia`; Photos may reject resources inside a protected Documents folder with error 3302.

```sh
mkdir -p /tmp/atlas-photo-fixtures
cp *.png /tmp/atlas-photo-fixtures/
xcrun simctl addmedia <simulator-UUID> /tmp/atlas-photo-fixtures/*.png
```
