begin
  Pledge.unveil({ 's'=>1 })
rescue Pledge::UnveilError => e
  'unveil path is not a string: 1' and e.message and ok = true
end
ok or raise
