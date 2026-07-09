begin
  Pledge.send(:_unveil, '.', 1)
rescue TypeError => e
  'Integer cannot be converted to String' == e.message and ok = true
end
ok or raise
