begin
  Pledge.unveil({'foo/bar'=>'r'})
rescue Pledge::UnveilError => e
  'directory in the path does not exist' == e.message and ok = true
end
ok or raise
