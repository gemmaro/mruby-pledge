Pledge.unveil({'Rakefile'=>'r'})
begin
  File.read('MIT-LICENSE')
rescue Errno::ENOENT
  ok = true
end
ok or raise
