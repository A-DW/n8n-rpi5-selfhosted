# Hardware and operating system

I host n8n on a Raspberry Pi 5 with 8GB of RAM, running Ubuntu Server 24.04. I use the board's standard specifications below as the hardware baseline for this project.

## Hardware specifications

| Component | Specification |
| --- | --- |
| Board | Raspberry Pi 5, 8GB model |
| Processor | Broadcom BCM2712, quad-core 64-bit Arm Cortex-A76 at 2.4GHz, with cryptography extensions |
| CPU cache | 512KB L2 per core and 2MB shared L3 |
| Memory | 8GB LPDDR4X-4267 SDRAM |
| GPU | VideoCore VII |
| Display output | Two micro-HDMI ports supporting dual 4K displays at 60Hz, with HDR support |
| Video decoding | 4K at 60fps HEVC decoding |
| Wired networking | Gigabit Ethernet; PoE+ requires a separate compatible HAT |
| Wireless networking | Dual-band 802.11ac Wi-Fi |
| Bluetooth | Bluetooth 5.0 and Bluetooth Low Energy |
| USB | Two USB 3.0 ports supporting simultaneous 5Gbps operation, plus two USB 2.0 ports |
| Storage interface | microSD slot with high-speed SDR104 support |
| PCIe | PCIe 2.0 x1; an M.2 device requires a separate HAT or adapter |
| Camera/display interfaces | Two four-lane MIPI camera/display transceivers |
| GPIO | Standard Raspberry Pi 40-pin header |
| Power input | 5V/5A DC via USB-C, with Power Delivery support |
| Other features | Power button and real-time clock with external battery support |

Source: [Raspberry Pi 5 official product specifications](https://www.raspberrypi.com/products/raspberry-pi-5/).

These are board capabilities, not a list of installed accessories. The storage interface does not identify my installed drive or its capacity. The power specification does not identify my PSU model, and neither a PoE+ HAT, an M.2 adapter, nor an RTC battery is implied to be installed. My storage device, PSU, and cooling accessories are not specified in this chapter.

## Operating system

I run Ubuntu Server 24.04 and deploy n8n in Docker. I keep hostnames, addresses, storage identifiers, and other machine-specific values out of this public-facing reference.

## Local inventory

```bash
uname -m
cat /etc/os-release
lsblk -o NAME,TYPE,SIZE,FSTYPE,MOUNTPOINTS
df -h /
timedatectl status
```

I use these commands to inspect the actual host rather than treating product specifications as runtime measurements. I review their output before sharing it because it can contain identifying details.
