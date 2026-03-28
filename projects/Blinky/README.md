# Blinky

## 

```bash
mix deps.get

mix atomvm.packbeam

mix atomvm.esp32.flash --port /dev/ttyUSB0 --baud 921600

screen /dev/ttyUSB0 115200
# Exit: Ctrl-a Ctrl-\
# Sleep screen: Ctrl-a Ctrl-d 
```