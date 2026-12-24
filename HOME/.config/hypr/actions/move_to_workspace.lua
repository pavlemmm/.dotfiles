-- Moving a grouped window normally takes the entire group along.
return function(offset)
  return function()
    local window = hl.get_active_window()
    if not window then return end

    local workspace = window.workspace
    if not workspace or workspace.special then return end
    if offset == "-1" and workspace.id == 1 then return end

    if window.group then
      hl.dispatch(hl.dsp.window.move({ out_of_group = true }))
      if window.group then return end
    end
    hl.dispatch(hl.dsp.window.move({ window = window, workspace = offset, follow = true }))
  end
end
