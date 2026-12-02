# Game settings

`/lazy settings` (part of plain `/lazy`) sets these the same on every computer. They live in `Modules/Settings/CVars.lua`. Names the client doesn't know are skipped and listed in the status line, so one `/lazy` shows which ones Forever supports.

## What Lazy sets, and why

**Combat: faster, fewer mistakes**

| Setting | Value | Why |
|---|---|---|
| `ActionButtonUseKeyDown` | 1 | Spells fire when the key goes down, not when you let go |
| `SpellQueueWindow` | 150 | Queue the next spell a little early. Rule of thumb: your ping + 100 ms |
| `autoSelfCast` | 1 | Shift heals land on you when no friend is targeted (no Shift+1 first) |
| `enableMouseoverCast` | 1 | Forever's native mouseover cast: a spell goes to the unit under the mouse, else your target. Heal a party member, Polymorph an add or Roots a runner without switching target. The game's Mouseover Cast Key stays None (Shift and Ctrl are Lazy's layers). Applies to every spell, damage too: keep the cursor off mobs you don't want to pull |
| `interactOnLeftClick` | 0 | No accidental NPC or corpse clicks mid-fight |
| `lockActionBars` | 1 | Spells can't be dragged off the bars by accident |
| `deselectOnClick` | 0 | Sticky targeting: clicking the ground keeps your target |
| `SoftTargetInteract` | 3 | Interact key: one key loots, talks to NPCs, picks up quest objects. Bound to **Ctrl+A** |

**What you see**

| Setting | Value | Why |
|---|---|---|
| `showTargetOfTarget` | 1 | See who your target is hitting |
| `nameplateShowEnemies` | 1 | Enemy nameplates (Classic caps their range at 20 yards; raising it is blocked) |
| `nameplateShowClassColor` | 1 | Enemy players' nameplates in class colour (Forever's name; Classic's `ShowClassColorInNameplate` doesn't exist there) |
| `statusText`, `statusTextDisplay` | 1, BOTH | Health and mana as numbers and percent |
| `threatWarning`, `threatShowNumeric` | 3, 1 | Warning before you pull aggro in a group |
| `colorChatNamesByClass` | 1 | Names in chat in class colour |
| `chatBubbles` | 1 | Speech bubbles over heads |
| `profanityFilter` | 0 | Chat as written |
| `showTutorials` | 0 | No tutorial popups on new characters |

**Questing and loot**

| Setting | Value | Why |
|---|---|---|
| `autoLootDefault` | 1 | Loot everything with one click |
| `lootUnderMouse` | 1 | Loot window opens at the cursor |
| `autoQuestWatch` | 1 | New quests are tracked automatically |
| `instantQuestText` | 1 | Quest text appears at once instead of fading in |
| `combinedBags` | 1 | One bag window (native Bagnon replacement, if Forever has it) |

**Camera and sound**

| Setting | Value | Why |
|---|---|---|
| `cameraDistanceMaxZoomFactor` | 2.6 | Zoom further out |
| `cameraSmoothStyle` | 0 | Camera doesn't swing back behind you on its own |
| `Sound_EnableSoundWhenGameIsInBG` | 1 | Hear whispers and ready checks while in another window |
| `scriptErrors` | 1 | Show Lua errors (while Lazy is untested) |

## Left out on purpose

- **Per computer:** graphics, background FPS cap (`maxFPSBk`), window size, sound device. Different on every machine, so set them by hand.
- **Nameplate range:** `nameplateMaxDistance` is capped at 20 yards in Classic and the game blocks changing it.

## Seeing every setting

Two exports, both out of combat:

- `/lazy export settings` copies every setting you've changed from the game default (graphics and account values left out). Paste it here to make it the baseline.
- `/lazy export settings all` saves **every** setting the client has, with its value, default and description. Type `/reload`, then send `WTF/Account/<ACCOUNT>/SavedVariables/Lazy.lua`. That file is the complete list for Forever, to go through for anything useful.

If the client can't list its settings, both exports say so. Then send the `SET` lines from `WTF/Config.wtf` instead (remove `accountName` and `accountList` first).
