Pledge.pledge('')

success = false
begin
  Pledge.pledge('rpath')
rescue Pledge::Error => e
  'attempt to increase permissions' == e.message or raise "[error:expected] #{e.message.inspect}"
  success = true
end
success or raise
