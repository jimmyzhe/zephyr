.. zephyr:board:: adp_corvette_t1

Overview
********

ADP-Corvette-T1 is an Andes development board based on the Telink TLSR9518A wireless SoC, supporting
IEEE 802.15.4 based protocols such as Thread. It has an on-board PCB antenna, Arduino Uno R3
compatible headers, a built-in USB-to-UART bridge and a built-in V5 debugger for flash programming
and debugging.

More information about the board can be found at the `ADP-Corvette-T1`_ website.

Hardware
********

The TLSR9518A SoC integrates a 32-bit RISC-V MCU (Andes D25F), DSP, AI Engine, 2.4 GHz ISM
Radio, 256 KB SRAM (128 KB of Data Local Memory and 128 KB of Instruction Local Memory),
external Flash memory, and other peripheral blocks.

The ADP-Corvette-T1 board provides the following hardware components:

- TLSR9518A SoC with an on-board PCB antenna
- 4 MB external SPI Flash memory
- APDS-9960 proximity, ambient light and gesture sensor on I2C
- LPS22HB pressure sensor on I2C
- Arduino Uno R3 compatible headers
- Micro USB interface with a USB-to-UART bridge
- Built-in V5 debugger

Supported Features
==================

.. zephyr:board-supported-hw::

Default configuration and IOs
=============================

System Clock
------------

The board is configured to use the 24 MHz external crystal oscillator with the on-chip PLL/DIV
generating the 48 MHz system clock.

Serial Port
-----------

The Zephyr console output is assigned to UART1 (TX: PC6, RX: PC7), which is connected to the
USB-to-UART bridge. The default settings are 115200 8N1.

Programming and debugging
*************************

.. zephyr:board-supported-runners::

For debugging zephyr applications or burning them into flash, you will need to
connect the board to the host computer with the USB cable and execute the
Andes ICE management software, ICEman, on this host computer. The board has a
built-in V5 debugger, so no external AICE is needed.

Building
========

You can build applications in the usual way. Here is an example for
the :zephyr:code-sample:`hello_world` application.

.. zephyr-app-commands::
   :zephyr-app: samples/hello_world
   :board: adp_corvette_t1
   :goals: build

Flashing
========

Before flashing, you have to download ICEman (``ice.zip``) from the
`Andes Development Kit`_, and the flash burner ``SPI_burn`` (in ``flash/bin``)
from the `Telink RISC-V Linux Toolchain`_. The flash burner of the Andes
Development Kit does not support this board.

At first, you should run ICEman when flashing and debugging program.

.. code-block:: console

   # Enable execute file permission of ICEman
   chmod a+x ./ICEman

   # Running the ICEman server
   sudo ./ICEman -Z v5

.. note::

   To run ICEman commands as a normal user, you will need to install the
   :file:`70-ndsusb-v1.rules` udev rules file (usually by placing it in
   :file:`/etc/udev/rules.d`, then unplugging and plugging the
   board in again via USB.).

The board boots from flash, so you need to burn the program (``zephyr.bin``)
into flash memory and execute it.

.. code-block:: console

   # Check the ICEman server is running
   # Burn the program into flash and execute it
   SPI_burn --verify --image build/zephyr/zephyr.bin

Open a serial terminal with the following settings:

- Speed: 115200
- Data: 8 bits
- Parity: None
- Stop bits: 1

you should see the following message in the terminal:

.. code-block:: console

   Hello World! adp_corvette_t1/tlsr9518

Debugging
=========

.. code-block:: console

   # Check the ICEman server is running
   # Debug program
   riscv64-zephyr-elf-gdb build/zephyr/zephyr.elf
   (gdb) target remote :1111
   (gdb) monitor reset halt

Please follow the flashing section to burn the program into flash memory first.
Then, you can use GDB to debug program by above commands but do NOT execute ``load``
command since the program has been placed in the flash memory.

References
**********

.. target-notes::

.. _ADP-Corvette-T1: https://www.andestech.com/en/products-solutions/andeshape-platforms/corvette-t1/

.. _Andes Development Kit: https://github.com/andestech/Andes-Development-Kit/releases

.. _Telink RISC-V Linux Toolchain: https://wiki.telink-semi.cn/tools_and_sdk/Tools/IDE/telink_riscv_linux_toolchain.zip
