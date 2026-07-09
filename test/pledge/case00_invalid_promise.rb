success = false
begin
  Pledge.pledge('foo')
rescue Pledge::Error => e
  'invalid promise in promises string' == e.message or raise
  success = true
end
success or raise
