ARGV => [String => perm]
Pledge.unveil({'.'=>perm})
begin
  File.read('MIT-LICENSE')
rescue Errno::EACCES
  success = true
end
success or raise
