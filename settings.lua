-- Startup settings apply to all Arc Reactors when prototypes are loaded.
data:extend({
  {
    type = "bool-setting",
    name = "arc-reactor", -- Preserve existing setting key for upgrades.
    setting_type = "startup",
    default_value = true,
    order = "a"
  },
  {
    type = "int-setting",
    name = "arc-reactor-output-mw",
    setting_type = "startup",
    default_value = 100,
    minimum_value = 1,
    maximum_value = 10000,
    order = "b"
  }
})
