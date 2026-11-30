# Hardware and operating system

I host n8n on a Raspberry Pi 5 running Ubuntu Server 24.04. RAM, storage, power supply, and cooling details are not recorded here until confirmed.

## Local inventory

```bash
uname -m
cat /etc/os-release
lsblk -o NAME,TYPE,SIZE,FSTYPE,MOUNTPOINTS
df -h /
timedatectl status
```

These are diagnostic commands, not recorded test results. Before deployment I need to verify architecture, image support, available storage, system time, cooling, and reliable power. I review inventory output before sharing it because it can reveal identifying details.
