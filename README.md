<picture>
  <source media="(max-width: 640px)" srcset="./docs/images/cover-mobile.webp">
  <img src="./docs/images/cover.webp" width="100%" alt="World Objects · FiveM">
</picture>

Place local props and animated peds in FiveM, then show the nearest location tip as players approach.

<p align="center">
  <a href="#install">Install</a> &nbsp;·&nbsp;
  <a href="#configure">Configure</a> &nbsp;·&nbsp;
  <a href="#verify">Verify</a>
</p>

<details>
<summary>Location prompt · Current NUI preview</summary>

<p align="center">
  <img src="./docs/images/prompt.webp" width="460" alt="Traditional Chinese location tip with an amber object icon and the X key to dismiss">
</p>

[View the earlier in-game prompt](https://github.com/user-attachments/assets/403ea8a5-1a23-4db3-b71a-4f764992ff8a)

</details>

## Install

Use a FiveM server with ESX Legacy (`es_extended` with `imports.lua`). From your server's `resources` directory, run

```sh
git clone https://github.com/jonathan0626/jonathan_object.git
```

Start ESX and any custom model or map resources before this resource in `server.cfg`.

```cfg
ensure es_extended
ensure jonathan_object
```

The supplied [placements](config.lua) include custom assets such as `ore5` and `creature01`. Supply those assets separately or replace their entries with stock models. The NUI uses local files and requires no build step.

## Configure

For a first test, replace `Config.Props` in `config.lua` with the following list. Keep the distance settings above it. The fourth coordinate is the heading in degrees.

```lua
Config.Props = {
    {
        model = 'prop_worklight_01a',
        coords = vector4(2358.27, 3117.24, 47.21, -50.0),
        title = '醫務部',
        description = '死亡後會復活在醫務部',
        textsize = 14
    },
    {
        ped = 's_m_m_doctor_01',
        coords = vector4(2355.27, 3117.24, 47.21, 90.0),
        anim = { dict = 'amb@world_human_clipboard@male@idle_a', name = 'idle_c' }
    }
}
```

| Setting | Default | Behavior |
| --- | ---: | --- |
| `Config.propdistance` | 300 m | Spawn local entities near each placement. |
| `Config.despawn_buffer` | 20 m | Keep entities for another 20 m beyond the spawn boundary. |
| `Config.textdistance` | 3 m | Show the closest title or description. |
| `Config.clearprop_radius` | 300 m | Limit the admin cleanup area. |

For a group, add `radius = 30, maxprop = 8, mindistance = 2.0` to a model entry. Each client samples its own positions inside the circle. The label stays at the configured center. If spacing leaves no room, the group can contain fewer objects.

**X** dismisses the current tip until the player leaves its text range. Tips describe locations. Connect gameplay such as crafting, harvesting or respawning separately.

### Streaming and cleanup

The client checks nearby grid cells every 500 ms. Placements that need the same model or animation dictionary share one request and one five-second timeout. A row of identical lamps can wait on one worker while the other three load nearby assets. Failed placements retry after 15 seconds. A missing animation leaves the ped standing.

The in-game `/clearprops` command requires the ESX `admin` group. It removes nearby unprotected objects on the caller's client and skips configured models, mission entities, attached objects and networked objects. It can affect other local scenery, so review the radius first.

## Verify

Run the offline checks from the repository root with Lua 5.4 and Node.js 20 or later.

```sh
lua tests/run.lua
node --test tests/nui.test.cjs
```

The suites simulate FiveM natives and NUI messages. In game, approach the work light, press **X**, leave the text radius and return. Move beyond the unload boundary and back to check that only one light appears.

<p align="center">
  <a href="https://github.com/jonathan0626#fivem-scripts"><picture><source media="(max-width: 720px)" srcset="./docs/images/j-tech/all-mobile.svg"><img width="100%" src="./docs/images/j-tech/all.svg" alt="J-Tech Scripts — All 12 FiveM scripts"></picture></a><br>
  <a href="https://github.com/jonathan0626/jonathan_propmenu"><picture><source media="(max-width: 720px)" srcset="./docs/images/j-tech/propmenu-mobile.svg"><img width="33.33%" src="./docs/images/j-tech/propmenu.svg" alt="Prop Menu — Inspect 3D models"></picture></a><a href="https://github.com/jonathan0626/jonathan_npc"><picture><source media="(max-width: 720px)" srcset="./docs/images/j-tech/npc-mobile.svg"><img width="33.33%" src="./docs/images/j-tech/npc.svg" alt="Custom NPCs — Animations &amp; labels"></picture></a><a href="https://github.com/jonathan0626/jonathan_blips"><picture><source media="(max-width: 720px)" srcset="./docs/images/j-tech/blips-mobile.svg"><img width="33.33%" src="./docs/images/j-tech/blips.svg" alt="Map Blips — GPS waypoints"></picture></a>
</p>

[MIT License](LICENSE) · Jonathan Peng
