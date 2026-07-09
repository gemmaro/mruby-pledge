File.open('test/_test', 'w') {}
Pledge.pledge('wpath rpath')
File.open('test/_test', 'r+') {|f| f.write('1')}
'1' == File.read('test/_test') or raise
