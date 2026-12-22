# Easy Power

Easy Power is a lightweight Factorio 2.1 mod that adds the **Arc Reactor**, a craftable, fuel-free power source for sandbox, creative, testing, and megabase building.

## Features

- Craft an Arc Reactor from 10 iron plates, 10 copper plates, and 5 electronic circuits.
- Place the Arc Reactor on an electrical network to generate electricity continuously.
- Configure each reactor's maximum output from **1 MW to 10,000 MW (10 GW)** in startup settings (default: **100 MW**).
- Enable or disable Arc Reactor crafting through a startup setting (enabled by default). Existing placed reactors are not removed by disabling crafting.
- English plus 12 additional locales: German, French, Spanish (Spain), Portuguese (Brazil), Russian, Ukrainian, Polish, Italian, Japanese, Korean, Simplified Chinese, and Traditional Chinese.

## Installation

Download the mod from the Factorio mod portal when the 2.1 release is published, or place the repository contents in your Factorio `mods/easy-power` directory. Restart or reload mods after changing startup settings.

## Configuration

Open **Settings → Mod settings → Startup**:

| Setting | Default | Description |
| --- | --- | --- |
| **Enable Arc Reactor crafting** | On | Toggles whether the Arc Reactor recipe can be crafted. |
| **Arc Reactor power output (MW)** | 100 | Sets maximum continuous output for each Arc Reactor (1–10,000 MW). |

**Note:** The setting affects all reactors equally. It is not an individual per-reactor setting. Output is fixed at prototype-load time, so changing the startup value requires a mod reload.

## Compatibility

- **Factorio 2.1**; requires `base >= 2.1.0`.
- Does not require Space Age.
- Based on the vanilla electric energy interface.
- The Arc Reactor is a separate entity and item (`arc-reactor`), not a replacement for the base game's energy interface.
- The original startup setting key `arc-reactor` is retained for compatibility.

## Localizations

Locale strings cover item, recipe, entity, mod metadata, and startup settings. Community proofreaders are welcome. To propose a correction, edit `locale/<language-code>/locale.cfg` and open a pull request.

## License

See [LICENSE](LICENSE).
