begin
  Pledge.send(:_unveil, 1, 'r')
rescue TypeError => e
  'Integer cannot be converted to String' == e.message and ok = true
end
ok or raise
