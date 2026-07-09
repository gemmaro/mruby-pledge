Pledge.unveil({'.'=>'r'})
begin
  File.open('MIT-LICENSE', 'w') {}
rescue Errno::EACCES
  success = true
end
success or raise
