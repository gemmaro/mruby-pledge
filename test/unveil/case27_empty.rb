Pledge.unveil({})
begin
  Pledge.unveil({})
rescue Pledge::UnveilError => e
  'attempt to increase permissions, path not accessible, or unveil already locked' == e.message and ok = true
end
ok or raise
