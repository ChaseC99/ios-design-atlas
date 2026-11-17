# Contributing an example

## Add an entry

1. Create `catalog/<category>/<stable-id>/`.
2. Add a self-contained SwiftUI view with a `NavigationStack` preview.
3. Add `README.md` with the metadata below, a one-sentence description, a small Swift example, and original references. The website uses the opening paragraph and first fenced `swift` block.
4. Add `captures/manifest.json`, initially `{ "captures": [] }`.
5. Run `npm run sync`, then `npm run build`, and build the Atlas scheme in Xcode.

```yaml
---
id: example-id
title: Example title
summary: What this example helps someone understand.
category: Presentation
family: Popovers
order: 10
kind: native
demoMinIOS: "18.0"
swiftFile: ExampleDemo.swift
view: ExampleDemo
apis: [popover]
tags: [adaptive, sizing]
---
```

IDs, Swift filenames, and view names must be unique. Prefer one small concept with useful controls over several nearly identical entries. Keep code in the Swift file; the website displays that exact file. Use Markdown-relative links for screenshots and source so the README remains useful on GitHub.

Keep the short snippet self-contained and focused on the essential API. The full demo stays available in a collapsed disclosure. Avoid walkthroughs, observation lists, comparison checklists, and promotional sidebars on the website.

For an extended reference, add a `## Usage guide` section with `###` topic headings. The detail page renders that section with links to each topic. Link to sibling entries as `../<entry-id>/README.md` for navigation on GitHub and the website.

Build examples around a concrete interface question and verify the result in the Atlas app. Keep the device, content, and framing fixed while changing one component, modifier, or argument. Label each configuration with its Swift expression and describe the visible difference. Record gestures and transitions when a still image cannot show the behavior.

Write original code, explanations, sample content, and visual compositions. External examples can inform research; develop each demonstration independently around the catalog’s needs. Use Apple documentation for API references and capture media from the runnable Atlas example.

Set `oneChange: true` for a focused, captured comparison to include it in the homepage’s “One-change examples” collection. Name the visible difference in the card summary so readers can find it without knowing the API.

Use named `captureVariants` for configuration screenshots. The site shows the available settings for one iOS generation at a time. It initially selects the latest available generation in `featuredOS`, or the latest captured generation. Set `compareVersions: true` when the release difference is the subject, and use `featuredOS` to specify the releases to place together. Keep exact point releases and device names on the figures.

Use `## Visual examples` for a guide with annotated crops. Set `visualExamplesOS` to the generation shown in its images. Under each `###` heading, add a caption, a table labeled with the settings and device, and a fenced Swift excerpt. Link each image to its original PNG. An optional link title such as `"Crop 0 0.85 1 0.15"` frames the bottom 15% on the website using normalized x, y, width, and height. GitHub displays the original image.

Categories and source paths are discovered from the catalog automatically. Adding a collection does not require editing website navigation.

## Capture a presentation

Run `npm run sync`, then select the generated `CatalogCaptureTests` for the desired examples and simulators in Xcode. Each test launches `--entry <id> --capture` and stores an attachment named `atlas--<id>--default`. Capture mode hides unrelated demonstration controls and uses light appearance with Large text. Normal launches retain the interactive controls.

The comparison set is **iOS 18, iOS 26, and iOS 27**, where the API and simulator support the example. Keep source, state, appearance, locale, and text size consistent, and record device differences. Use the actual point-release version, not only its generation. Do not automatically open camera, microphone, purchase, or account flows while collecting screenshots.

Use `framing: "isolated"` only for centered alerts. The website centers the presentation in a square preview; clicking it opens the unedited full-screen PNG. Sheets, anchored popovers, and full interfaces use `framing: "screen"`.

For a repeatable command-line run, list available devices with `xcrun simctl list devices available`, then run:

```sh
node scripts/capture-catalog.mjs --devices <simulator-UUIDs> \
  --entries alert-actions,alert-text-fields --output work/alert-comparison
```

Comma-separate device UUIDs. The runner records runtime metadata and source hashes before building, exports attachments, and leaves import as a separate review step. Its environment JSON lets the importer reject captures if the source has changed since the run. Keep the catalog frozen while the runner is active.

For **iPhone Duo**, publish the full display with its real camera opening and status indicators. The capture runner holds the tested state, takes a native `simctl io … screenshot --display=primary --mask=alpha` of the closed display, and attaches that PNG to the test. Use the runner for Duo; an ordinary XCTest framebuffer screenshot can omit the hardware mask. Check that the outer corners are transparent and the clock, indicators, and black camera opening are visible in the same frame. Earlier black-masked attachments are preserved in `captures/originals/`. Their gallery PNGs use the native closed-display alpha mask at the same resolution. Keep the unmasked historical files in the manifest, but use a new display capture in web galleries, Markdown comparisons, and previews. Never paint the camera onto an old image. The closed display does not establish what happens in an open posture.

Use a uniquely named simulator dedicated to Atlas captures. Another project's test runner can take over a shared default simulator between readiness checks and screenshots. The harness checks that Atlas remains in the foreground, but every image still needs visual review before import. Do not interrupt another app to reclaim a shared device.

Simulator builds use ad-hoc signing (`CODE_SIGNING_ALLOWED=YES CODE_SIGN_IDENTITY=-`). No development certificate is needed. Keep signing enabled when installing manually: an unsigned build can display an App Intent widget's configuration editor while failing to render its timeline.

You can also export attachments from an Xcode test run with `xcresulttool`:

```sh
xcrun xcresulttool export attachments --path /path/to/TestResults.xcresult --output-path work/exported-captures
```

Use the capture importer described by `node scripts/import-captures.mjs --help`. Supply the actual device, runtime, SDK, and settings for that run. The importer saves original PNGs under the entry, updates its provenance manifest, and adds normal Markdown image links. Review every imported image before committing it.

Use a fixed appearance, locale, and text size for comparisons. Record accessibility variants as separate captures. Do not relabel a screenshot as a different OS, silently replace historical captures, or infer runtime behavior from SDK availability. If code changed after a capture, regenerate it or preserve the original source revision.

## Checks

- `npm run validate`: metadata, unique IDs, local links, source references, and capture provenance.
- `npm run build`: validation, Astro type checks, static rendering, and Pagefind indexing.
- Xcode Product → Test: meaningful interaction checks and repeatable capture scenarios.
- Visually inspect a phone layout, a wide layout, and at least one example detail page on the website.

Generated outputs in `work/`, `website/dist/`, and `website/.astro/` are ignored. Generated app registration and source symlinks are tracked so a fresh checkout can open in Xcode immediately.

## Collections and availability

Use a unique kebab-case entry ID and Swift filename across the catalog. `category` groups the app and website; `order` places entries within the overall catalog. `demoMinIOS` is the actual minimum runtime, and sync generates the corresponding availability guard.

Set `captureNavigation: true` when the subject needs the app's outer navigation stack. Set it to `false` for isolated presentations or examples that own a navigation container. Set `ownsNavigation: true` only for the latter; the normal app then provides a separate route back to Atlas. Capture mode omits that catalog control.

A capture-ready example responds to `--entry <id> --capture`, exposes `capture-ready` on its rendered subject, and uses deterministic sample data. `npm run sync` generates a native XCTest per entry. Unsupported runtimes are skipped. Run the selected `CatalogCaptureTests` on iOS 18, 26, and 27, export the attachments, and import them with the existing importer. Use `captureStyle: isolated` only for centered alerts that can safely be previewed in a square; sheets, anchored popovers, and full interfaces use `screen`.

Compare the original images before committing. For split views, sidebars, inspectors, and adaptive popovers, also record a wide iPad capture. A screenshot documents a specific state; it does not prove an animation, gesture, or accessibility behavior.

For a large comparison run, `node scripts/sync-capture-tests.mjs --skip-existing` generates tests that skip OS generations already captured from the same Swift source hash. Regenerate with `npm run sync` afterward to restore normal tests. This optimization is for iPhone-only runs and only uses existing iPhone captures. Generate the normal tests before running iPad or Duo-specific comparisons.

Native menus can declare `captureAction: tap` or `longPress`, with `capture-open` on their real trigger. `captureReadyLabel` waits for a system action whose identifier is not preserved. Keyboard subjects declare `captureKeyboard: true` and put `capture-focus` on the editable field; the harness checks for an already-visible software keyboard before tapping and asserts the real software keyboard is visible.

For a system-generated button such as the toolbar’s More button, a capture variant can use `action: tapSystemButton`, `actionLabel: More`, and a `readyLabel` unique to the open menu.

Use `captureScroll: true` when the initial subject requires an actual upward scroll. `captureState` describes the recorded state, and `captureEnvironmentNotes` records local locale, direction, or display overrides without changing device settings.

Set `captureManual: true` with `captureManualReason` for system surfaces that cannot be truthfully recorded inside the app, such as installed widgets. The generated test skips them rather than treating an app preview as a Home Screen capture.

StoreKit entries use `captureStoreKit: true` and the shared local fixture described in [the StoreKit guide](catalog/purchases/STOREKIT.md). Run those tests serially. The harness loads fictional product metadata and waits for `storekit-products-loaded`; it never taps purchase, restore, management, or redemption actions.

### System surfaces

Widgets, Live Activities, and Control Center controls need captures of the installed extension. Their in-app previews are not substitutes for system UI. Install the current Atlas build, open the surface on an Atlas test simulator, and record it:

```sh
node scripts/capture-system-surface.mjs \
  --device <simulator-UUID> --entry live-activities \
  --state 'Lock Screen; active fictional journey' \
  --output work/live-activity-review
```

Review `capture.png` before importing its record:

```sh
node scripts/capture-system-surface.mjs --import work/live-activity-review/record.json
```

The script preserves the original PNG and records the simulator runtime, build toolchain, system appearance, text size, locale, scenario, source hash, and `simctl-system-surface` capture method. It rejects changed image/source hashes and duplicate imports. The recorder does not build or install the app; verify that the installed build matches the source before recording. Use separate records for active, stale, ended, or interactive states. A successful activity request or intent invocation does not establish that its visible result is correct.

For Apple-app case studies, keep the observed system screen distinct from the accompanying original SwiftUI study. Pass `--source-app <bundle-id> --label 'Apple Settings'` when recording another app. The visible label identifies the subject; the source hash identifies the accompanying Atlas study, not Apple's implementation. Record the observed version and avoid claiming that a public-API adaptation reproduces private implementation details.

### Compare settings before repeating runtimes

A comparison should isolate the setting it teaches. Keep content, viewport, scroll position, and appearance consistent. Use native specimens with labels or named `captureVariants` in an entry's frontmatter:

```yaml
featuredOS: [27]
captureVariants:
  - id: plain
    label: Plain
    code: .listStyle(.plain)
    versions: [27]
  - id: inset-grouped
    label: Inset grouped
    code: .listStyle(.insetGrouped)
    versions: [27]
```

The standalone view reads `ProcessInfo.processInfo.environment["ATLAS_VARIANT"]` to select its initial configuration. Normal app launches retain interactive controls. Each variant gets an independent XCTest and attachment, so one failed interaction does not suppress the rest. Variants can specify `appearance` (`light`/`dark`), `textSize` (`large`/`xxxLarge`/`accessibility3`), `devices` (`iphone`/`ipad`), and capture action/readiness/keyboard/scroll overrides. Prefer a fixed scroll offset over a swipe when the offset itself is not being demonstrated. Label local accessibility preview overrides explicitly.

The runner freezes variant labels, modifiers, appearance, and text size alongside source hashes in its environment metadata. The importer preserves those descriptions in the capture manifest. Review pixels before import, including native popups and offscreen content. `featuredOS` is an editorial choice after visual review, never automatic proof that versions behave identically. The version picker exposes the available releases. Earlier takes for a selected release remain under “Other captures.”

For a variant that requires a reviewed native interaction, set `manual: true` and `manualReason`. Its generated test skips that scenario. Record the actual surface with `capture-system-surface.mjs --variant <variant-id> --appearance light --text-size large` so the capture keeps the same setting label and modifier as automatic variants. Declare the effective app settings after checking them, including local overrides; these flags do not change the app. For example, select real photo fixtures before recording an ordered picker or its loaded result.

Run `node scripts/comparison-status.mjs` to see which declared comparisons still need captures from the current source. Use `--json` for the exact missing variant, runtime, and device combinations. Older images remain useful historical evidence but do not complete a current-source comparison.

Optional `captureFocus: {x: 0, y: 0, width: 1, height: 0.28}` uses normalized image bounds for a close-up. It changes website framing only; clicking opens the original complete PNG. Use matching bounds across a comparison and retain enough context to identify the native surface.

### Motion recordings

Use `recordingVariants` for effects that a settled screenshot cannot explain. Each variant supplies `id`, `label`, `durationSeconds`, optional `code`, and supported `versions`. The demo reads `ATLAS_RECORDING=1` and `ATLAS_VARIANT`, runs a cancellable native sequence with endpoint pauses, and keeps normal interaction unchanged. Capture an already installed, matching signed build:

```sh
node scripts/record-motion.mjs --device <simulator-UUID> --entry animation-curves --variant curves --output work/curves-review
node scripts/record-motion.mjs --import work/curves-review/record.json
```

Review the recording before the separate import step. Original MP4s and their hashes live in the entry's `recordings/` directory; website videos use manual playback controls and do not autoplay. Reduced-motion previews must be clearly labeled. Do not infer timing, interaction, or accessibility behavior from a static frame.
