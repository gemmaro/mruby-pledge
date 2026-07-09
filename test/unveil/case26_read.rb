Pledge.unveil({'.'=>'r', 'MIT-LICENSE'=>''})
begin
  File.read('MIT-LICENSE')
rescue Errno::EACCES
  ok = true
end
ok or raise
