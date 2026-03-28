defmodule Blinky do
  def start() do
    pin = 2
    GPIO.set_pin_mode(pin, :output)
    loop(pin, :low)
  end

  defp loop(pin, level) do
    :io.format(~c"Setting pin ~p ~p~n", [pin, level])
    GPIO.digital_write(pin, level)
    Process.sleep(500)
    loop(pin, toggle(level))
  end

  defp toggle(:high) do
    :low
  end

  defp toggle(:low) do
    :high
  end
end
