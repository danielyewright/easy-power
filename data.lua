-- Clone the base game's energy interface so the Arc Reactor keeps its
-- supported electric network connections and vanilla appearance.
local power_mw = settings.startup["arc-reactor-output-mw"].value
local power = tostring(power_mw) .. "MW"

local reactor = table.deepcopy(data.raw["electric-energy-interface"]["electric-energy-interface"])
reactor.name = "arc-reactor"
reactor.hidden = false
reactor.minable = {mining_time = 0.1, result = "arc-reactor"}
reactor.energy_production = power
reactor.energy_usage = "0W"
reactor.energy_source.buffer_capacity = tostring(power_mw) .. "MJ"
reactor.energy_source.output_flow_limit = power
reactor.energy_source.input_flow_limit = "0W"
reactor.energy_source.usage_priority = "primary-output"
reactor.gui_mode = "none" -- Output is set through the startup setting.

local item = table.deepcopy(data.raw["item"]["electric-energy-interface"])
item.name = "arc-reactor"
item.hidden = false
item.place_result = "arc-reactor"
item.subgroup = "energy"
item.order = "z[arc-reactor]"

local recipe = {
  type = "recipe",
  name = "arc-reactor",
  enabled = settings.startup["arc-reactor"].value,
  energy_required = 1,
  ingredients = {
    {type = "item", name = "iron-plate", amount = 1}
  },
  results = {
    {type = "item", name = "arc-reactor", amount = 1}
  }
}

data:extend({reactor, item, recipe})
