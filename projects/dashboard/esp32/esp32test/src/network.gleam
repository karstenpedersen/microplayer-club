import gleam/dynamic/decode
import gleam/erlang/atom

pub type Socket

@external(erlang, "network", "wait_for_sta")
pub fn wait_for_sta(
  config: List(#(atom.Atom, String)),
  timeout_ms: Int,
) -> Result(decode.Dynamic, decode.Dynamic)

@external(erlang, "gen_tcp", "connect")
pub fn tcp_connect(
  host: List(Int),
  port: Int,
  opts: List(decode.Dynamic),
) -> Result(Socket, decode.Dynamic)

@external(erlang, "gen_tcp", "send")
pub fn tcp_send(socket: Socket, data: String) -> Result(Nil, decode.Dynamic)

@external(erlang, "gen_tcp", "close")
pub fn tcp_close(socket: Socket) -> Nil
