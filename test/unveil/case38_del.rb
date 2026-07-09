Pledge.unveil({ '.'=>'w' })
begin
  File.delete('test/_test')
rescue Errno::EACCES
  ok = true
end
ok or raise
