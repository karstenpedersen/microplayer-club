ATOMVM_IMAGE := "AtomVM-esp32-v0.6.5.img"
ATOMVM_IMAGE_URL := "https://github.com/atomvm/AtomVM/releases/download/v0.6.5" / ATOMVM_IMAGE
ATOMVM_FOLDER := ".atomvm"
ATOMVM_IMAGE_PATH := ATOMVM_FOLDER / ATOMVM_IMAGE

# list recipes
default:
    @just --list

# get flash id
flash-id port:
    @esptool -p {{ port }} flash-id

# write flash
write-flash port:
    @just erase-flash {{ port }}

    @esptool --chip auto --port {{ port }} --baud 921600 --before default-reset --after hard_reset write-flash -u --flash-mode dio --flash-freq 40m --flash-size detect 0x1000 {{ ATOMVM_IMAGE_PATH }}

# erase flash
erase-flash port:
    @esptool --chip auto --port {{ port }} --baud 921600 erase-flash

# attach using screen
screen port:
    @screen {{ port }} 115200

# get atomvm image
get-atomvm-img:
    mkdir -p {{ ATOMVM_FOLDER }}
    wget {{ ATOMVM_IMAGE }}
