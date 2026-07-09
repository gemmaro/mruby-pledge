Pledge.unveil({})
begin
  Dir.open('.') {}
rescue Errno::ENOENT
  success = true
end
success or raise
