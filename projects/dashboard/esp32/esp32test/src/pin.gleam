pub type Value {
  High
  Low
}

pub type Mode {
  Input
  Output
}

@external(erlang, "gpio", "set_pin_mode")
pub fn set_mode(pin: Int, mode: Mode) -> Nil

@external(erlang, "gpio", "digital_write")
pub fn set(pin: Int, level: Value) -> Nil

pub fn toggle(value: Value) -> Value {
  case value {
    High -> Low
    Low -> High
  }
}

pub fn mode_to_string(mode: Mode) -> String {
  case mode {
    Input -> "input"
    Output -> "output"
  }
}

pub fn value_to_string(value: Value) -> String {
  case value {
    High -> "high"
    Low -> "low"
  }
}
