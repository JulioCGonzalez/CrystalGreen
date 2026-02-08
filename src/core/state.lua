--[[
  Simple state machine for game states (map, battle, menu).
  Can be replaced by hump.gamestate for more features.
]]

local State = {}
State.states = {}
State.current = nil

function State.register(name, state)
  State.states[name] = state
end

function State.switch(name, ...)
  local state = State.states[name]
  if not state then
    error("Unknown state: " .. tostring(name))
  end
  if State.current and State.current.exit then
    State.current.exit()
  end
  State.current = state
  if State.onSwitch then
    State.onSwitch(name, state, ...)
  end
end

function State.getCurrent()
  return State.current
end

return State
