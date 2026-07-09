begin
  Pledge._unveil('.', 'f')
rescue NoMethodError
  ok = true
end
ok or raise
