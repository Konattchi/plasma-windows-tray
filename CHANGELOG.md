# Changelog

## Unreleased

### Added

- Optional icon-only System Tray popup: *Popup: Show item names* in the
  General settings page (`showPopupLabels`, default on). With names hidden the
  upper Plasmoid section becomes a compact icon grid, and item names move into
  tooltips (also for the compact application overflow).
- Popup sizes itself to its items: *Popup: Size to fit its items* (General
  page, `popupFitContents`, default on). The overview shrinks or grows to fit
  the Plasmoid section and the compact application overflow; opening an
  applet page restores the normal popup size. With item names hidden the
  width follows the item count too (up to 8 icons per row, never narrower
  than the header), and the app overflow packs icons at their natural size.
- *App icon spacing* (General page, `appIconSpacing`): Compact, Medium
  (default, lines up with the widget grid) or Wide (the names-layout cell
  width) for the app overflow row in the icon-only, size-to-fit popup.
- *Use full-color app icons* (General page, `colorAppIcons`, default off):
  application tray items such as Steam or Discord show the app's normal
  colored icon (from its desktop entry, or the tray icon name without a
  `_tray_mono`/`-symbolic`-style suffix) instead of a one-color tray icon.
  Attention icons are still honoured; items without a match keep their icon.
- *Icon color* (General page, `iconColorMode`/`iconColor`, default Theme):
  tint monochrome tray icons with the accent color or a custom color.
- *Line between widgets and apps* (`popupSeparator`, default off): a
  separator between the popup's widget grid and its application icons.
- *Allow resizing* (`popupResizable`, default off): with *Size to fit its
  items* on, the fitted size becomes the minimum and the popup's free edges
  can be dragged to make it larger; the size is remembered.
  Opening a widget page no longer changes it: going back or reopening
  the popup restores the overview size the user chose.
- *Popup header* (`popupHeader`): Title and buttons (default) / Buttons
  only / Hidden (clean) for the popup overview; widget pages keep their
  header and back button.
- *Gap between widgets and apps* (`popupSectionGap`): Normal (default) /
  Wide / Extra wide spacing around the separator line.
- *Widget icon size* (`widgetIconSize`): Small / Medium (default) / Large /
  Extra large for the widget icons in the popup.
- Settings: tray entries are back on their own *Entries* page; *General*
  holds only the panel and popup options.
- `tools/install-dev-build.sh` developer helper for reinstalling a locally
  rebuilt plugin into an existing managed installation.

### Fixed

- Reordering on the panel landed on the wrong icon when *Direction* (reverse
  icon order) was enabled or the locale is right-to-left: drop targets were
  computed left-to-right from cell arithmetic. Targets now come from
  `GridView.indexAt()` and the before/after half is mirrored as needed
  (also covers bottom-to-top vertical panels).
- Panel reordering used `QCursor::pos()` after the drag finished, which can be
  stale during Wayland drag-and-drop. Drops on the panel now use the drop
  event's own position.
- Reordering inside the popup's Plasmoid grid uses `indexAt()` too, so it
  stays correct with any column count or scroll position.
- Icon-only popup grid no longer collapses to a single full-width cell: the
  cell width no longer depends on the scrollbar-dependent `availableWidth`
  (binding loop).
- Popup items no longer stay highlighted after the pointer leaves them.
- Dragging between the panel and the popup no longer leaves the tray stuck
  (stale icon on the panel, hover dead until the popup was reopened) or
  crashes plasmashell. Starting a drag deactivated the popup, which collapsed
  it and rebuilt its delegates, destroying the drag source while
  `QDrag::exec()` was still running. The popup now stays open during a tray
  drag, the collapse re-filter is deferred until the drag ends, and
  panel <-> popup moves are applied on the next event-loop turn after the
  drag finishes.
- `rebuild-after-plasma-update.sh` accepts any `v6.8.*` tag, matching the
  installer.

### Verified

- Patch applies, builds and runs on Plasma 6.8.3 (CachyOS, Wayland).

## 1.0.0

Initial public release, with post-release hardening kept within the 1.0.0 line.

### Added

- Windows-style compact overflow for application-owned system tray items.
- Drag-and-drop between the panel tray and popup.
- Persistent ordering of visible tray icons.
- Persistent ordering of popup tray icons.
- Persistent ordering of built-in Plasma applets.
- Exact popup-to-panel placement using stable target identity.
- Native Plasma theme-aware tooltips for the popup header controls.
- Safe install, restore, verify, and compatibility-build helper scripts.
- `reapply.sh` for safely restoring the mod after Plasma package updates overwrite the patched plugin.
- Immutable stock-plugin backup and Plasma 6.7 compatibility guard.
- Non-destructive installer and reapply dry-run checks.
- Release checks for both patch hashes, shell syntax, executable script modes, privacy residue, and publication placeholders.

### Verified

- End-to-end installation on KDE Plasma 6.7.4.
- Restore to the immutable stock-plugin backup.
- Reinstallation after restore.
- Reapplication after a Plasma package update replaced the modified System Tray plugin.
- Tray icon ordering persists across temporary removal and reapplication of the mod.
