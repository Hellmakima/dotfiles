--- @sync entry

local ratios = {
  { 0, 1, 4 },
  { 1, 4, 5 },
}

return {
  entry = function(state)
    state.index = state.index == 1 and 2 or 1

    rt.mgr.ratio = ratios[state.index]
    ya.emit("app:resize", {})
  end,
}
