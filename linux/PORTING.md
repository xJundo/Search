# Porting ledger: every Swift file of Search, and where it stands on Linux

Status: `todo` · `done` · `adapt` (Apple-only API: needs a Linux equivalent, see the note) · `blocked` (no equivalent exists yet).

## Sources/Search

| File | Lines | Status | Linux note |
|---|---:|---|---|
| Search/About.swift | 92 | todo |  |
| Search/Accounts.swift | 330 | todo |  |
| Search/AddressCommands.swift | 203 | todo |  |
| Search/AddressLine.swift | 180 | todo |  |
| Search/Address.swift | 173 | todo |  |
| Search/AdWalls.swift | 161 | todo |  |
| Search/AgentBanner.swift | 368 | todo |  |
| Search/AgentControl.swift | 1984 | todo |  |
| Search/AgentTrust.swift | 465 | todo |  |
| Search/AIAssist.swift | 616 | todo |  |
| Search/AIClient.swift | 318 | todo |  |
| Search/AIEngine.swift | 588 | adapt | Apple on-device model → local engine (llama.cpp) or API |
| Search/AIPage.swift | 371 | todo |  |
| Search/AISignIn.swift | 99 | todo |  |
| Search/AI.swift | 187 | todo |  |
| Search/AppleKeeper.swift | 710 | adapt | same |
| Search/ApplePasswordsOffer.swift | 114 | adapt |  |
| Search/ApplePasswordsProtocol.swift | 701 | adapt | same |
| Search/ApplePasswordsSettings.swift | 242 | adapt |  |
| Search/ApplePasswords.swift | 852 | adapt | Apple Passwords app → libsecret / Bitwarden CLI |
| Search/AppSites.swift | 142 | todo |  |
| Search/App.swift | 2815 | todo |  |
| Search/Archive.swift | 330 | todo |  |
| Search/AtRestLine.swift | 162 | todo |  |
| Search/AtRest.swift | 341 | todo |  |
| Search/AutoScroll.swift | 107 | todo |  |
| Search/BenchSeams.swift | 91 | todo |  |
| Search/Bench.swift | 8287 | todo |  |
| Search/BlockedPopups.swift | 249 | todo |  |
| Search/BookmarksBar.swift | 535 | todo |  |
| Search/BookmarksExport.swift | 59 | todo |  |
| Search/BookmarksFile.swift | 227 | todo |  |
| Search/Bookmarks.swift | 2097 | todo |  |
| Search/BrowserPinFolders.swift | 261 | todo |  |
| Search/Browser.swift | 12550 | todo |  |
| Search/CaptivePortalBar.swift | 48 | todo |  |
| Search/CaptivePortal.swift | 398 | todo |  |
| Search/CaptureChoices.swift | 145 | todo |  |
| Search/CaptureSign.swift | 111 | todo |  |
| Search/Cards.swift | 935 | todo |  |
| Search/CardsUI.swift | 265 | todo |  |
| Search/CleanLink.swift | 75 | todo |  |
| Search/ClientCertificates.swift | 322 | todo |  |
| Search/Closing.swift | 111 | todo |  |
| Search/ColumnCarry.swift | 136 | todo |  |
| Search/ColumnMenu.swift | 70 | todo |  |
| Search/CompositionReturn.swift | 38 | todo |  |
| Search/Crx.swift | 307 | adapt | CRX3 fetch and signature check is portable; running it is blocked (see Extensions) |
| Search/Curtain.swift | 888 | todo |  |
| Search/CustomFilters.swift | 419 | todo |  |
| Search/DataPages.swift | 267 | todo |  |
| Search/DateOrder.swift | 21 | todo |  |
| Search/Design.swift | 1001 | todo |  |
| Search/DevMode.swift | 185 | todo |  |
| Search/DevToolsPackages.swift | 990 | todo | Web Inspector built into WebKitGTK covers part of it |
| Search/Dialogs.swift | 572 | todo |  |
| Search/DNSRetry.swift | 234 | todo |  |
| Search/DownloadFlight.swift | 232 | todo |  |
| Search/DownloadsFloat.swift | 317 | todo |  |
| Search/DuskColours.swift | 833 | todo |  |
| Search/Dusk.swift | 775 | todo |  |
| Search/EmailTypo.swift | 100 | todo |  |
| Search/EngineSuggest.swift | 229 | todo |  |
| Search/Engine.swift | 91 | todo |  |
| Search/ExtensionCapture.swift | 498 | adapt |  |
| Search/ExtensionDevtools.swift | 635 | adapt |  |
| Search/ExtensionExternal.swift | 186 | adapt |  |
| Search/ExtensionFetch.swift | 953 | adapt |  |
| Search/ExtensionFiles.swift | 42 | adapt |  |
| Search/ExtensionNative.swift | 800 | adapt |  |
| Search/ExtensionOffscreen.swift | 293 | adapt |  |
| Search/ExtensionOptionalGrants.swift | 146 | adapt |  |
| Search/ExtensionPageScript.swift | 311 | adapt |  |
| Search/ExtensionPopup.swift | 555 | adapt |  |
| Search/ExtensionRedirectPolicy.swift | 127 | adapt |  |
| Search/ExtensionReturnNavigation.swift | 106 | adapt |  |
| Search/ExtensionSandbox.swift | 123 | adapt |  |
| Search/ExtensionShims.swift | 8063 | blocked | depends on a running extension controller |
| Search/ExtensionSiteAccess.swift | 345 | adapt |  |
| Search/ExtensionSocket.swift | 187 | adapt |  |
| Search/Extensions.swift | 3379 | blocked | WebKitGTK 2.5x parses extensions (WebKitWebExtension) but cannot run them yet: no controller |
| Search/ExtensionsUI.swift | 549 | adapt |  |
| Search/ExtensionWatch.swift | 313 | adapt |  |
| Search/ExtensionWorkerRecovery.swift | 197 | adapt |  |
| Search/Fetching.swift | 929 | todo |  |
| Search/FilterRules.swift | 280 | todo |  |
| Search/Find.swift | 162 | todo |  |
| Search/Float.swift | 1883 | todo |  |
| Search/FolderPeek.swift | 295 | todo |  |
| Search/FoldFrames.swift | 350 | todo |  |
| Search/Fold.swift | 1591 | todo |  |
| Search/Forms.swift | 1471 | todo |  |
| Search/FrameRate.swift | 156 | adapt |  |
| Search/FrameZoom.swift | 38 | todo |  |
| Search/FullScreenEscape.swift | 422 | adapt |  |
| Search/FullScreenLights.swift | 75 | adapt |  |
| Search/FullScreenReturn.swift | 169 | adapt |  |
| Search/FullScreenReveal.swift | 182 | adapt |  |
| Search/FullScreenTitle.swift | 34 | adapt |  |
| Search/FullScreenTransition.swift | 104 | adapt |  |
| Search/Fuzzy.swift | 114 | todo |  |
| Search/Glass.swift | 360 | adapt | macOS Liquid Glass → GTK CSS + Hyprland blur |
| Search/GoToSelection.swift | 177 | todo |  |
| Search/Handoff.swift | 82 | blocked | Apple Continuity only; KDE Connect could carry the current page |
| Search/Hidden.swift | 154 | todo |  |
| Search/History.swift | 964 | todo |  |
| Search/HomeGrid.swift | 63 | todo |  |
| Search/HomeTheme.swift | 457 | todo |  |
| Search/HomeTiles.swift | 968 | todo |  |
| Search/HotKey.swift | 100 | adapt | global hotkey → Hyprland bind calling search-browser over D-Bus |
| Search/HTTPAuthentication.swift | 100 | todo |  |
| Search/ICloudStandIn.swift | 78 | adapt |  |
| Search/ICloudSync.swift | 1912 | adapt | no iCloud on Linux → sync through a folder (Syncthing/Nextcloud), as SYNC.md's folder sync |
| Search/IconBackdrop.swift | 266 | todo |  |
| Search/Icons.swift | 1055 | todo |  |
| Search/ImageBackdrop.swift | 24 | todo |  |
| Search/ImageMenu.swift | 419 | todo |  |
| Search/ImportArc.swift | 358 | todo |  |
| Search/ImportFile.swift | 403 | todo |  |
| Search/ImportGeckoTabs.swift | 99 | todo |  |
| Search/ImportPanel.swift | 684 | todo |  |
| Search/ImportRecord.swift | 60 | todo |  |
| Search/ImportSession.swift | 351 | todo |  |
| Search/ImportSidebars.swift | 648 | todo |  |
| Search/Import.swift | 1653 | todo |  |
| Search/ImportWebKit.swift | 328 | adapt |  |
| Search/ImportZen.swift | 466 | todo |  |
| Search/Inspector.swift | 400 | todo |  |
| Search/InternalPages.swift | 183 | todo |  |
| Search/IPhoneAsk.swift | 235 | blocked | iPhone beta sign-up, Mac-only |
| Search/KeptScroll.swift | 36 | todo |  |
| Search/KeyLayout.swift | 129 | todo |  |
| Search/Keyword.swift | 83 | todo |  |
| Search/Launcher.swift | 893 | todo |  |
| Search/Lights.swift | 204 | adapt |  |
| Search/LinkChooserPanel.swift | 418 | todo |  |
| Search/LinkChooser.swift | 116 | todo |  |
| Search/Links.swift | 733 | todo |  |
| Search/LiquidTab.swift | 317 | adapt | same |
| Search/Little.swift | 1032 | todo |  |
| Search/LiveFolders.swift | 393 | todo |  |
| Search/LiveRate.swift | 62 | todo |  |
| Search/LoadTurns.swift | 137 | todo |  |
| Search/LocalText.swift | 23 | todo |  |
| Search/Loot.swift | 160 | todo |  |
| Search/Markdown.swift | 1074 | todo |  |
| Search/MeCard.swift | 184 | todo |  |
| Search/MediaKeys.swift | 233 | adapt | MPRIS2 over D-Bus |
| Search/MeetPiP.swift | 579 | todo |  |
| Search/MenuImages.swift | 25 | todo |  |
| Search/MergeHint.swift | 85 | todo |  |
| Search/MovePicked.swift | 169 | todo |  |
| Search/NativePiP.swift | 165 | adapt | floating always-on-top window, pinned by a Hyprland rule |
| Search/Notifications.swift | 503 | adapt | UserNotifications → org.freedesktop.Notifications |
| Search/Omnibox.swift | 1174 | todo |  |
| Search/OneWindow.swift | 479 | todo |  |
| Search/OptIn.swift | 528 | adapt |  |
| Search/PaceFrames.swift | 162 | adapt |  |
| Search/PageDrafts.swift | 73 | todo |  |
| Search/PageFind.swift | 1121 | todo |  |
| Search/PageHands.swift | 757 | todo |  |
| Search/PageOutline.swift | 666 | todo |  |
| Search/PageQuestions.swift | 180 | todo |  |
| Search/PaneStage.swift | 1395 | todo |  |
| Search/Passkeys.swift | 1432 | blocked | WebKitGTK has no platform passkey authenticator; security keys over USB only |
| Search/Passwords.swift | 282 | todo |  |
| Search/PDFUnclip.swift | 67 | todo |  |
| Search/Peek.swift | 522 | todo |  |
| Search/PerfLog.swift | 77 | todo |  |
| Search/PinDrop.swift | 141 | todo |  |
| Search/PinFolders.swift | 496 | todo |  |
| Search/PinFolderViews.swift | 286 | todo |  |
| Search/PinIconHome.swift | 113 | todo |  |
| Search/PinPreview.swift | 282 | todo |  |
| Search/Pins.swift | 239 | todo |  |
| Search/Plate.swift | 307 | todo |  |
| Search/Player.swift | 206 | todo |  |
| Search/PointerLock.swift | 213 | todo |  |
| Search/PopoverSide.swift | 255 | todo |  |
| Search/PopupGesture.swift | 236 | todo |  |
| Search/Prefs.swift | 2520 | todo |  |
| Search/Privacy.swift | 157 | todo |  |
| Search/Profiles.swift | 474 | todo |  |
| Search/Proxy.swift | 395 | adapt | WebKitGTK NetworkProxySettings |
| Search/Reader.swift | 622 | todo |  |
| Search/Recall.swift | 742 | todo |  |
| Search/RecordingIndicator.swift | 249 | todo |  |
| Search/Registrable.swift | 25 | todo |  |
| Search/Relaunch.swift | 58 | adapt |  |
| Search/SafariApps.swift | 206 | adapt | Safari web apps → .desktop web apps (as Omarchy's own) |
| Search/Screenshots.swift | 215 | todo |  |
| Search/Scripting.swift | 188 | adapt | AppleScript → D-Bus interface |
| Search/Scrollbars.swift | 47 | todo |  |
| Search/ScrollFrames.swift | 324 | todo |  |
| Search/SecureInput.swift | 93 | adapt | macOS Secure Event Input → nothing to do on Wayland (isolated by design) |
| Search/SessionCookies.swift | 708 | todo |  |
| Search/Session.swift | 221 | todo |  |
| Search/SettingsIndex.swift | 1600 | todo |  |
| Search/Settings.swift | 2385 | todo |  |
| Search/Sharing.swift | 53 | adapt |  |
| Search/ShieldSettings.swift | 119 | todo |  |
| Search/Shield.swift | 335 | todo |  |
| Search/ShortcutsPage.swift | 263 | todo |  |
| Search/Shortcuts.swift | 731 | todo |  |
| Search/SideIcons.swift | 413 | todo |  |
| Search/SidePanel.swift | 981 | todo |  |
| Search/Side.swift | 3499 | todo |  |
| Search/SiteCard.swift | 1020 | todo |  |
| Search/SiteLocation.swift | 228 | todo |  |
| Search/SiteSearch.swift | 398 | todo |  |
| Search/SiteStyles.swift | 302 | todo |  |
| Search/Sleep.swift | 708 | todo |  |
| Search/Snap.swift | 618 | todo |  |
| Search/SoundCloudAds.swift | 47 | todo |  |
| Search/SpaceGradient.swift | 923 | todo |  |
| Search/SpaceRoutes.swift | 277 | todo |  |
| Search/SpacesExport.swift | 383 | todo |  |
| Search/SpacesSpread.swift | 1339 | todo |  |
| Search/Spaces.swift | 2140 | todo |  |
| Search/SpaceSwipe.swift | 1481 | adapt |  |
| Search/SpaceWheel.swift | 183 | todo |  |
| Search/SplitControls.swift | 38 | todo |  |
| Search/Split.swift | 140 | todo |  |
| Search/SplitTabItem.swift | 419 | todo |  |
| Search/SplitView.swift | 518 | todo |  |
| Search/Stage.swift | 1624 | todo |  |
| Search/StatusLine.swift | 163 | todo |  |
| Search/StoreRelay.swift | 193 | todo |  |
| Search/Store.swift | 661 | todo |  |
| Search/Stuck.swift | 80 | todo |  |
| Search/Substitutions.swift | 93 | todo |  |
| Search/Swipe.swift | 242 | adapt |  |
| Search/SyncDefault.swift | 60 | adapt |  |
| Search/SyncMerge.swift | 497 | todo |  |
| Search/Sync.swift | 547 | todo |  |
| Search/TabBar.swift | 2910 | todo |  |
| Search/TabDrag.swift | 560 | todo |  |
| Search/TabGroups.swift | 428 | todo |  |
| Search/TabGroup.swift | 34 | todo |  |
| Search/TabJumps.swift | 36 | todo |  |
| Search/TabLift.swift | 114 | todo |  |
| Search/TabMemory.swift | 61 | todo |  |
| Search/TabOffers.swift | 146 | todo |  |
| Search/TabShortcutHint.swift | 28 | todo |  |
| Search/Tab.swift | 5158 | todo |  |
| Search/TabSwitcher.swift | 734 | todo |  |
| Search/ThemesPage.swift | 320 | todo |  |
| Search/TidyTitles.swift | 253 | todo |  |
| Search/Toolbar.swift | 101 | todo |  |
| Search/Translate.swift | 1154 | adapt | Apple Translation → local engine (Bergamot/Firefox Translations models) |
| Search/Trim.swift | 61 | todo |  |
| Search/Twins.swift | 485 | todo |  |
| Search/TypedPassword.swift | 161 | todo |  |
| Search/UnreadBadge.swift | 90 | todo |  |
| Search/UpdateNotice.swift | 230 | adapt |  |
| Search/Updater.swift | 754 | adapt | signed DMG feed → git pull + reinstall, or a pacman package |
| Search/UserScripts.swift | 606 | todo |  |
| Search/Vault.swift | 598 | adapt | macOS keychain → libsecret (GNOME Keyring / KWallet) |
| Search/VideoKeys.swift | 42 | todo |  |
| Search/Webmail.swift | 265 | todo |  |
| Search/WebProcess.swift | 31 | todo |  |
| Search/Welcome.swift | 603 | todo |  |
| Search/WhatsNew.swift | 1410 | adapt |  |
| Search/WheelGlide.swift | 182 | adapt |  |
| Search/WindowCorners.swift | 89 | adapt |  |
| Search/Windows.swift | 1218 | todo |  |
| Search/WindowTitle.swift | 80 | todo |  |
| Search/YouTubeAds.swift | 701 | todo |  |

## Sources/SearchPluginAPI

| File | Lines | Status | Linux note |
|---|---:|---|---|
| SearchPluginAPI/PluginAPI.swift | 119 | todo |  |

## Sources/DevToolsShared

| File | Lines | Status | Linux note |
|---|---:|---|---|
| DevToolsShared/DeviceToolbar.swift | 671 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsShared/DevToolsDock.swift | 307 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsShared/LighthouseRun.swift | 630 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsShared/LighthouseScripts.swift | 375 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsShared/Lighthouse.swift | 492 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsShared/PageObserver.swift | 484 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsShared/Recorder.swift | 747 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsShared/Session.swift | 205 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsShared/SpeedIndex.swift | 83 | todo | Web Inspector built into WebKitGTK covers part of it |

## Sources/DevToolsLite

| File | Lines | Status | Linux note |
|---|---:|---|---|
| DevToolsLite/Plugin.swift | 226 | todo | Web Inspector built into WebKitGTK covers part of it |

## Sources/DevToolsFull

| File | Lines | Status | Linux note |
|---|---:|---|---|
| DevToolsFull/DeveloperApplicationEditors.swift | 300 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperApplicationFrames.swift | 151 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperApplicationManifest.swift | 698 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperApplicationMore.swift | 295 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperApplicationMoreViews.swift | 199 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperApplicationScript.swift | 217 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperApplication.swift | 1166 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperApplicationTable.swift | 432 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperApplicationTree.swift | 418 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperApplicationView.swift | 898 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperChrome.swift | 127 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperColorContrast.swift | 229 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperCommandMenu.swift | 463 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperCompactScrollers.swift | 137 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperConsoleFormatters.swift | 421 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperConsoleFormattersView.swift | 214 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperConsoleFunctionDefinition.swift | 54 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperConsoleLogic.swift | 439 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperConsoleObjects.swift | 1425 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperConsoleScript.swift | 9 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperConsoleSettings.swift | 323 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperConsoleStyledCopy.swift | 100 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperConsoleSyntax.swift | 58 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperConsoleView.swift | 2153 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperControls.swift | 183 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperCookieRules.swift | 50 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperCoverage.swift | 857 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperCoverageView.swift | 253 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperCSSOverviewModel.swift | 148 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperCSSOverview.swift | 704 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperCSSOverviewView.swift | 442 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperDebuggerSidebar.swift | 1043 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperDebugger.swift | 1991 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperDOMTreeModel.swift | 744 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperDrawer.swift | 264 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperElementsAccessibilityTree.swift | 185 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperElementsAdoptedSheets.swift | 219 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperElementsAutomation.swift | 72 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperElementsBridgeScript.swift | 8 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperElementsEditing.swift | 1370 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperElementsListeners.swift | 72 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperElementsSettings.swift | 25 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperElementsSidebar.swift | 969 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperElementsView.swift | 1352 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperFilmstrip.swift | 70 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperFlameChartNavigation.swift | 53 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperFontEditor.swift | 202 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperGlobalListeners.swift | 86 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperHeaderOverridesEditor.swift | 318 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperHeaderOverrides.swift | 305 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperImageNaturalSize.swift | 68 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperInactiveCSS.swift | 167 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperInspectCommon.swift | 32 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperInspectorLink.swift | 78 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperIssuesIsolation.swift | 290 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperIssuesModel.swift | 620 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperIssues.swift | 1089 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperIssuesView.swift | 462 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperJSON.swift | 152 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperLiveMetrics.swift | 670 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperMemoryDetached.swift | 179 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperMemoryFiles.swift | 41 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperMemoryFilters.swift | 113 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperMemoryStatistics.swift | 83 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperMemory.swift | 1508 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperMemoryView.swift | 1259 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperNetworkBinary.swift | 180 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperNetworkBridgeScript.swift | 9 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperNetworkColumns.swift | 123 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperNetworkCookies.swift | 254 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperNetworkDetails.swift | 861 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperNetworkFilmstrip.swift | 209 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperNetworkFilter.swift | 531 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperNetworkFormats.swift | 439 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperNetworkFrameGroups.swift | 98 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperNetworkJSON.swift | 722 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperNetworkList.swift | 102 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperNetworkMediaPreview.swift | 227 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperNetworkOverviewWindow.swift | 150 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperNetworkPanes.swift | 706 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperNetworkResponseView.swift | 88 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperNetworkRowsCache.swift | 146 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperNetworkTimingPhases.swift | 99 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperNetworkTiming.swift | 138 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperNetworkToolbar.swift | 54 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperNetworkTools.swift | 843 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperNetworkTypeColors.swift | 57 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperNetworkView.swift | 1578 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperPerformanceAutomation.swift | 87 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperPerformanceBreadcrumbs.swift | 65 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperPerformanceCPU.swift | 98 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperPerformanceExtensions.swift | 392 | adapt | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperPerformanceFind.swift | 115 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperPerformanceGrouping.swift | 262 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperPerformanceHides.swift | 95 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperPerformanceHistoryMenu.swift | 31 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperPerformanceInsightsDelivery.swift | 540 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperPerformanceInsightsPage.swift | 157 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperPerformanceInsights.swift | 473 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperPerformanceScreenshots.swift | 109 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperPerformanceScript.swift | 54 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperPerformanceSidebar.swift | 199 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperPerformance.swift | 969 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperPerformanceThirdParties.swift | 52 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperPerformanceTrace.swift | 519 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperPerformanceTracks.swift | 298 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperPerformanceView.swift | 2359 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperQuickSource.swift | 164 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperResources.swift | 206 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperResourcesView.swift | 168 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperScreenshots.swift | 273 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperScriptProfile.swift | 152 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperServiceWorkers.swift | 138 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperServiceWorkersView.swift | 198 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperSessionModels.swift | 65 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperSettingsView.swift | 787 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperSheet.swift | 149 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperShortcutBindings.swift | 465 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperSlider.swift | 40 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperSourceLinks.swift | 87 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperSourceMaps.swift | 842 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperSourcesEditing.swift | 234 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperSourcesFolding.swift | 522 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperSourcesFormatting.swift | 808 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperSourcesGrouping.swift | 29 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperSourcesHighlighting.swift | 1028 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperSourcesHover.swift | 170 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperSourcesInlineValues.swift | 279 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperSourcesNavigator.swift | 704 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperSourcesOverrides.swift | 618 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperSourcesPreferences.swift | 96 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperSourcesQuickOpen.swift | 385 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperSourcesSearch.swift | 394 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperSourcesTabs.swift | 447 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperSourcesView.swift | 2315 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperSourcesWorkspace.swift | 817 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperStorageValuePreview.swift | 100 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperStyleAngle.swift | 237 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperStyleChains.swift | 161 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperStyleEditors.swift | 752 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperStylesEditing.swift | 1561 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperStyleSpecificity.swift | 315 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperTabBar.swift | 115 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperToolsBridgeScript.swift | 5 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperToolsDock.swift | 205 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperToolsKeys.swift | 590 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperToolsSessionTypes.swift | 429 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperToolsShell.swift | 367 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperTools.swift | 2363 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperToolsTheme.swift | 71 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperToolsView.swift | 680 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperToolsWindow.swift | 70 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DeveloperWorkers.swift | 84 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/DevToolsScripts.swift | 5524 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/FullAutomation.swift | 273 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/FullPlugin.swift | 253 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/Shims.swift | 186 | todo | Web Inspector built into WebKitGTK covers part of it |
| DevToolsFull/SourceCarets.swift | 131 | todo | Web Inspector built into WebKitGTK covers part of it |

