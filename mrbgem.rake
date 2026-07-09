# Copyright (c) 2026  gemmaro
#
# Permission is hereby granted, free of charge, to any person obtaining a copy
# of this software and associated documentation files (the "Software"), to
# deal in the Software without restriction, including without limitation the
# rights to use, copy, modify, merge, publish, distribute, sublicense, and/or
# sell copies of the Software, and to permit persons to whom the Software is
# furnished to do so, subject to the following conditions:
#
# The above copyright notice and this permission notice shall be included in
# all copies or substantial portions of the Software.
#
# THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
# IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
# FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL
# THE AUTHORS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER
# IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN
# CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.

# The summary and the description is same as CRuby pledge gem.

MRuby::Gem::Specification.new('mruby-pledge') do |spec|
  spec.license = 'MIT'
  spec.authors = 'gemmaro'
  spec.version = '0.1.0'
  spec.summary = 'Restrict system operations and file system access on OpenBSD'
  spec.homepage = 'https://codeberg.org/gemmaro/mruby-pledge'
  spec.description = <<END_TEXT
pledge exposes OpenBSD's pledge(2) and unveil(2) system calls to Ruby, allowing
a program to restrict the types of operations the program can do, and the file
system access the program has, after the point of call.  Unlike other similar
systems, pledge and unveil are specifically designed for programs that need to
use a wide variety of operations on initialization, but a fewer number after
initialization (when user input will be accepted).
END_TEXT
end
