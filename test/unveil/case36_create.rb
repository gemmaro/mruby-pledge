Pledge.unveil({ '.'=>'c' })
begin
  File.open('test/_new', 'w'){ |f| f.write('1') }
rescue Errno::EACCES
  ok = true
end
ok or raise
