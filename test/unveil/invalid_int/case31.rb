begin
  Pledge.unveil({ 1=>'s' })
rescue Pledge::UnveilError => e
  'unveil path is not a string: 1' and e.message and ok = true
end
ok or raise
