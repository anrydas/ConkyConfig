## Conky Configuration
### _A compact, color-sectioned system monitor for the Linux desktop, built on Conky_

[![App](https://img.shields.io/badge/App-Conky-purple)](https://github.com/brndnmtthws/conky/) [![For](https://img.shields.io/badge/For-Linux-green)](#) [![File](https://img.shields.io/badge/File-Config-blue)](https://conky.cc/config_settings) [![Conky](https://img.shields.io/badge/Conky-1.25.4%2B-lightgrey)](#)

🇺🇦 [Українська версія](README_ua.md)

[Official Conky GitHub Repository](https://github.com/brndnmtthws/conky/) | [Official Docs: Variables](https://conky.cc/variables) | [Official Docs: Configuration settings](https://conky.cc/config_settings)

### 💡 Purpose
A ready-to-use Conky config that shows the main system parameters on the desktop in a brief, color-separated view: system, CPU, memory, temperatures, storage, network and top processes. Three alternative layouts with even more information are included in `variants/`.

### 📃 Features
- color-separate blocks view
- compact and brief view of main system parameters
- [battery](#Battery) colored status (**Ch** => Charging, **Dis** => Discharging, **Full**)
- overall **CPU** usage and frequency and separate Cores usage
- total **RAM** and **SWAP** usage
- [temperature](#Temperature) of **CPU, GPU, HDD** with **gradient** graph - ❗ it works fine with **1.18.1_pre version**, old versions may not show gradient
- [storage](#Storage) usage, **I/O read/write**, upto 2 mounted disks shows, plus removable drives
- [network](#Network): only active local IPs, **VPN** address when connected, statistics for **Wired** and/or **Wireless** with Down/Up info and current **Wi-Fi** info
- overall **Top** processes and separate using **CPU/MEM/IO**
- [alternative layouts](#Variants): dense table, minimal lines, graph grid

### ⭐ Advantages
- **Compact** – everything fits into a ~300 px column at the screen edge.
- **Lightweight** – built-in Conky variables where possible, external commands are cached with `execi`.
- **Easy to adapt** – disks, mount points and network interfaces are set through templates in one place.

### 📱 Screenshots
<table>
  <tr>
    <td align="center"><img src="files/conky_screen-02.png" width="200" alt="Screenshot" /></td>
    <td align="center"><img src="files/conky_screen.png" width="200" alt="Screenshot" /></td>
    <td align="center"><img src="files/conky_screen-03.png" width="200" alt="Screenshot" /></td>
  </tr>
</table>

### 📌 Using

#### Battery<a id='Battery' />
**_`get_bat.sh` prints the colored battery status for the SYSTEM block_**
- usage: `get_bat.sh [N]`, where `N` is the battery number (`BAT1` by default)
- prints `N/A` if the battery is not present

#### Temperature<a id='Temperature' />
**_Values are read from named sensor chips, so the result does not depend on the `sensors` output order_**
- CPU – `acpitz`, average – `k10temp` (Tctl), HDD – `drivetemp`, GPU – `nvidia-smi`
- HDD temperature needs the `drivetemp` module: `echo drivetemp | sudo tee /etc/modules-load.d/drivetemp.conf`

#### Storage<a id='Storage' />
**_Two fixed disks via `template0` and removable drives `/dev/sdb`, `/dev/sdc` via `template1`_**
- `get_usb.sh <device>` prints mount name, partition, size and usage of every partition of the device

#### Network<a id='Network' />
**_Local IPs of active physical interfaces only (no loopback, docker, bridges), external IP, VPN line_**
- `get_vpn.sh` prints `IP (interface)` of every active VPN (point-to-point interface: WireGuard, OpenVPN tun, PPP); the VPN line is shown only while a VPN is up

#### Variants<a id='Variants' />
**_Alternative configs in `variants/` with more information in a laconic view_**
- `conky_dense.conf` – monospace table: per-core load and frequency, governor, all temperatures, battery draw and health, every mount point, gateway, TCP connections, top by CPU/MEM/IO/time
- `conky_minimal.conf` – one line per subsystem with icon, bar and values, big clock, 12 mini bars for cores
- `conky_graphs.conf` – 2-column grid of small graphs: CPU/RAM, temperatures, network, disk I/O, plus a compact text block
- run: `conky -c variants/<name>.conf`

### 🚀 Running
Copy `conky.conf`, `get_bat.sh`, `get_usb.sh` and `get_vpn.sh` into `~/.config/conky/` or run conky with another config path (in that case make sure the paths to the scripts in `conky.conf` are absolute):
```shell
cp conky.conf get_*.sh ~/.config/conky/   # install
conky -d -c <path_to_conky.conf_file>                   # run as daemon
```

#### 👉 Make sure you made changes in conky.conf file according to your system configuration:
- change battery number (if necessary)
- change CPU cores to your own
- correct Temperature section to your system config (sensor chip names in `sensors` output)
- correct Storage section with your system drive names (like /dev/sda or /dev/nvme0n1); change names of removable drives
- change names of Network interfaces
- you may need to change update interval, set by default to 3 sec; it stored in `update_interval` variable
- for multiple monitors (aka [Xinerama](https://en.wikipedia.org/wiki/Xinerama) or [Multihead](https://wiki.archlinux.org/title/multihead)) change the `xinerama_head` parameter from 0 (default) to 1,2,3,...

📕 💬 See [Compile Conky from sources](files/compile.md) if you want to take last version with features you need.

###### _Made by -=:dAs:=-_
