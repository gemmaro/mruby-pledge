#--
# Copyright (c) 2016-2026 Jeremy Evans and contributors
# Copyright (c) 2026      gemmaro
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
#++

module Pledge
  # Limit access to the file system using unveil(2).  +paths+ should be a hash
  # where keys are paths and values are the access permissions for that path.  Each
  # value should be a string with the following characters specifying what
  # permissions are allowed:
  #
  # r :: Allow read access to existing files and directories
  # w :: Allow write access to existing files and directories
  # c :: Allow create/delete access for new files and directories
  # x :: Allow execute access to programs
  #
  # You can use the empty string as permissions if you want to allow no access
  # to the given path, even if you have granted some access to a folder above
  # the given folder.
  #
  # If called with an empty hash, adds an unveil of +/+ with no permissions,
  # which denies all access to the file system if +unveil_without_lock+
  # was not called previously.
  def unveil(paths)
    if paths.empty?
      paths = {'/'=>''}
    end

    unveil_without_lock(paths)
    _finalize_unveil!
  end

  # Same as unveil, but allows for future calls to unveil or unveil_without_lock.
  def unveil_without_lock(paths)
    paths = Hash[paths]

    paths.to_a.each do |path, perm|
      unless path.is_a?(String)
        raise UnveilError, "unveil path is not a string: #{path.inspect}"
      end

      case perm
      when String
        # nothing to do
      else
        raise UnveilError, "unveil permission is not a string: #{perm.inspect}"
      end
    end

    paths.each do |path, perm|
      _unveil(path, perm)
    end

    nil
  end

  extend Pledge

  ##
  # :method: pledge
  # :call-seq:
  #   pledge (promise, execpromise = nil)
  #
  # +promise+ and +execpromise+ can be string or nil.
end
