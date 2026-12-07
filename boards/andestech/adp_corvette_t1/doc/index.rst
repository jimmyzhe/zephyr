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

Applications for the ``adp_corvette_t1`` board can be built, flashed and
debugged in the usual way (see :ref:`build_an_application` and
:ref:`application_run` for more details). Flashing and debugging require the
Andes ICE management software, ICEman. The board has a built-in V5 debugger,
so connect it to the host computer with the USB cable, and no external AICE is
needed.

Flashing
========

The board is configured to be flashed with the ``andes-iceman`` runner. Download
ICEman (``ice.zip``) from the `Andes Development Kit`_, and the flash burner
``SPI_burn`` (in ``flash/bin``) from the `Telink RISC-V Linux Toolchain`_. The
flash burner of the Andes Development Kit does not support this board. Add both
to ``PATH``, or pass their paths with ``--iceman`` and ``--spi-burn``.

.. note::

   To run ICEman commands as a normal user, you will need to install the
   :file:`70-ndsusb-v1.rules` udev rules file (usually by placing it in
   :file:`/etc/udev/rules.d`, then unplugging and plugging the
   board in again via USB.).

The runner programs ``zephyr.bin`` into the flash with ``SPI_burn``, and the
board boots from the flash.

ICEman can run on the local host or on a remote host.

Local ICEman
------------

By default, the runner starts ICEman on the host the board is connected to, and
stops it when done:

.. zephyr-app-commands::
   :zephyr-app: samples/hello_world
   :board: adp_corvette_t1
   :goals: build flash

You should see the following message on the console:

.. code-block:: console

   *** Booting Zephyr OS build vX.Y.Z ***
   Hello World! adp_corvette_t1/tlsr9518

Remote ICEman
-------------

The runner can also connect to an ICEman already running on another host, for
example a host shared by several users. ICEman is a server and reports the
ports it listens on when it starts:

.. code-block:: console

   $ ./ICEman
   ...
   Burner listens on 2354
   Telnet port: 4444
   ...
   The core #0 listens on 1111.
   ICEman is ready to use.

Pass the host name or IP address of the ICEman with ``--iceman-host``, and the
ports from the ICEman output with these options:

- ``--burner-port``: the port in ``Burner listens on 2354``. ``SPI_burn``
  connects to it as a client to program the flash.
- ``--telnet-port``: the port in ``Telnet port: 4444``. The runner connects to
  it to send commands, which could reset the target.
- ``--gdb-port``: the port in ``The core #0 listens on 1111``. GDB connects to
  it to debug the image.

ICEman is not needed on the local host, but ``SPI_burn`` still is to program the
flash.

.. zephyr-app-commands::
   :zephyr-app: samples/hello_world
   :board: adp_corvette_t1
   :goals: build flash
   :flash-args: --iceman-host <host> --telnet-port <port> --gdb-port <port> --burner-port <port>

Debugging
=========

You can debug an application in the usual way. Here is an example for the
:zephyr:code-sample:`hello_world` application.

.. zephyr-app-commands::
   :zephyr-app: samples/hello_world
   :board: adp_corvette_t1
   :maybe-skip-config:
   :goals: debug

For a remote ICEman, pass the same options as for flashing.

References
**********

.. target-notes::

.. _ADP-Corvette-T1: https://www.andestech.com/en/products-solutions/andeshape-platforms/corvette-t1/

.. _Andes Development Kit: https://github.com/andestech/Andes-Development-Kit/releases

.. _Telink RISC-V Linux Toolchain: https://wiki.telink-semi.cn/tools_and_sdk/Tools/IDE/telink_riscv_linux_toolchain.zip
