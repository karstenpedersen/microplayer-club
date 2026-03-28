import gleam/erlang/process
import gleam/io
import pin

const led_pin = 2

pub fn blinky_start() {
  pin.set_mode(led_pin, pin.Output)

  blink(led_pin, pin.Low)
}

fn blink(led_pin: Int, level: pin.Value) {
  let new_value = pin.toggle(level)
  io.println("setting pin to " <> pin.value_to_string(new_value))
  pin.set(led_pin, level)
  process.sleep(1000)
  blink(led_pin, new_value)
}
