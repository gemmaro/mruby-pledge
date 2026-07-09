Pledge.pledge('inet rpath')
begin
  s = Socket.new(Socket::AF_INET, Socket::SOCK_DGRAM, 0)
  s.bind(Socket.sockaddr_in(0, "127.0.0.1"))
ensure
  s.close
end
