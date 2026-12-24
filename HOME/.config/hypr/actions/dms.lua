return function(command)
  return hl.dsp.exec_cmd("dms ipc call " .. command)
end
