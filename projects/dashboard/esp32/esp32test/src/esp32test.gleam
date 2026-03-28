import gleam/erlang/atom
import gleam/erlang/process
import gleam/io
import gleam/string
import network
import pin

const led_pin = 2

pub fn start() {
  io.println("Hello, from AtomVM!")

  let result =
    network.wait_for_sta(
      [
        #(atom.create("ssid"), "wifi"),
        #(atom.create("psk"), "TODO"),
      ],
      15_000,
    )

  case result {
    Ok(_) -> send_loop()
    Error(err) -> io.println("Failed waiting for STA: " <> string.inspect(err))
  }
}

fn send_loop() -> Nil {
  case network.tcp_connect([], 4000, []) {
    Ok(socket) -> {
      io.println("Connected to server")
      case network.tcp_send(socket, "Hello from ESP32!") {
        Ok(_) -> io.println("Send message")
        Error(err) ->
          io.println("Failed to send message: " <> string.inspect(err))
      }
    }
    Error(err) -> io.println("Failed to connect: " <> string.inspect(err))
  }
}
