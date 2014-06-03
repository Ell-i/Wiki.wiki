# [STM32F4-Discovery](http://www.st.com/web/catalog/tools/FM116/SC959/SS1532/PF252419) setup on Ubuntu Linux 12.04

## Installation

Following make up the toolchain:

* GCC - [GNU Compiler Collection](http://gcc.gnu.org), for ARM bare-metal target: `arm-none-eabi-*`
* OpenOCD - [Open On-Chip Debugger](http://openocd.sourceforge.net), board programmer and a debugger frontend
* STM32CubeF4 - [Standard libraries for STM32F4](http://www.st.com/web/en/catalog/tools/PF259243), including templates and examples

### Prerequisites

    % sudo apt-get install python-software-properties git build-essential curl unzip telnet \
        libtool automake pkg-config libusb-1.0-0-dev libusb-dev texinfo libftdi-dev screen

### GCC

    % sudo add-apt-repository ppa:terry.guo/gcc-arm-embedded
    % sudo apt-get update
    % sudo apt-get install gcc-arm-none-eabi

### OpenOCD

OpenOCD is best installed directly from source. In case you run into problems compiling latest
git HEAD, reset the repository to commit `ca218832bb` (release 0.8.0) and recompile.

    % git clone git://openocd.git.sourceforge.net/gitroot/openocd/openocd
    % cd openocd
    % ./bootstrap
    % ./configure
    % make
    % sudo make install
    % make installcheck

## Testing

You now have a working setup to test. Since `STM32CubeF4` doesn't contain Makefiles (and is rather
badly organized), we'll start off by using a pre-packaged code example from http://vedder.se/2012/07/usb-serial-on-stm32f4/.
The symlink accommodates the weird BINPATH used by this (and a fair number of other) package's Makefile.

    % mkdir ~/sat && ln -s /usr/bin ~/sat/bin
    % curl -LO http://vedder.se/wp-content/uploads/2012/07/STM32F4_USB_CDC.zip
    % unzip STM32F4_USB_CDC.zip
    % cd STM32F4_USB_CDC
    % make

Now the package is built. Connect a **USB A to USB Mini B** cable from target board port `CN1` to the PC
and a **USB A to USB Micro B** cable from target board port `CN5` port to the PC, and flash:

    % sudo openocd -f board/stm32f4discovery.cfg &
    % telnet localhost 4444
    > reset halt
    > flash write_image erase build/stm32f4_usb_cdc.bin 0x8000000
    > reset

Once the device is flashed and reset, it shows up as a `/dev/ttyACM0` device on the Linux host. Open up a second
to take a look.

    % sudo screen /dev/ttyACM0

### Using GDB

GDB can be used with the target through OpenOCD, although it's a bit buggy; attaching and tracing a running binary
will fail. This can be worked around automatically by inserting following content to `~/.gdbinit` file:

    set remote hardware-breakpoint-limit 6
    set remote hardware-watchpoint-limit 4
    target extended-remote :3333
    monitor reset halt
    load
    monitor reset halt

Test the debugger by inserting a breakpoint in the beginning of the neverending loop function:

    % arm-none-eabi-gdb build/stm32f4_usb_cdc.elf
    (gdb) break main.c:49
    (gdb) continue
    (gdb) backtrace
    (gdb) list
    (gdb) print GPIO_SetBits
    (gdb) continue

## STM32CubeF4

[STMicroelectronics](http://www.st.com) provides a complete code library, example and template package
for the STM32F4. Libraries used by the previous example are from this package, but unfortunately STM32CubeF4
doesn't contain Makefiles, the files are scattered around the tree and quality documentation varies between
difficult and impossible to find.

I haven't yet put the time into sorting all this out, so it's left as an excercise for the reader. References:

* [STM32F4-Discovery home](http://www.st.com/web/catalog/tools/FM116/SC959/SS1532/PF252419)
* [STM32F4xx family landing page](http://www.st.com/web/en/catalog/mmc/FM141/SC1169/SS1577/LN11)
* [STM32CubeF4](http://www.st.com/web/en/catalog/tools/PF259243)

I recommend inspecting the various linked PDF documents from the above pages. You also might want to try your
luck with this 3rd party effort to re-package STM official libraries:

* [https://github.com/Torrentula/STM32F4-workarea](STM32F4-workarea)

ELL-i also provides a runtime library for STM32F0/4 boards, but it's still a work-in-progress so your mileage may vary:

* [https://github.com/Ell-i/Runtime](ELL-i Runtime)

## Links

* [OpenOCD User Manual](http://openocd.sourceforge.net/doc/html/index.html)
* [Debugging With GDB](https://sourceware.org/gdb/current/onlinedocs/gdb/)
* [MP3 player example](http://vedder.se/2012/12/stm32f4-discovery-usb-host-and-mp3-player/)
* [Another setup tutorial](http://www.triplespark.net/elec/pdev/arm/stm32.html)
