success = false
begin
  Pledge.pledge()
rescue ArgumentError
  success = true
end
success or raise

success = false
begin
  Pledge.pledge('', '', '')
rescue ArgumentError
  success = true
end
success or raise
