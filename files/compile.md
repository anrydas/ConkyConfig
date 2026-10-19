## Compile Conky from sources
❗ Note that Conky **1.19.1_pre** have a bug which crashes application if it's config file was changed. So, make sure not using those version and **test compiled application before install**.

1. Install all necessary librarys:
```shell
sudo apt -y install \
   build-essential \
   libncurses5-dev \
   libncurses5w-dev \
   libxss-dev \
   libxxf86vm-dev \
   libxkbfile-dev \
   libxv-dev \
   libxdamage-dev \
   libfreetype6-dev \
   libxft-dev \
   libxinerama-dev \
   liblua5.4-dev \
   libimlib2-dev \
   libiw-dev
```
**libiw-dev** needs for **Wi-Fi** feature enabled only.
<br/>_Depending on your system config the list above can change._
2. Get sources from repository:
```shell
git clone https://github.com/brndnmtthws/conky.git
```
3. Goto **conky** directory and create **build** dir and goto into it
```shell
mkdir build && cd build
```
4. Configure the build with the **Wi-Fi** feature enabled (since Conky 1.25 `iwlib.h` is detected without any patches):
```shell
cmake -DBUILD_WLAN=ON ../
```
It may need to add something like this to cmake if it couldn't find freetype library:
```shell
cmake -DBUILD_WLAN=ON -DFREETYPE_INCLUDE_DIR_freetype2=/usr/include/freetype2 ../
```
5. Make application with command 
```shell
make
```
6. ❗ Test it (the built binary is in `src/`)!
```shell
./src/conky -c <path_to_config_file>
```
7. Install application into system
```shell
sudo make install
```
8. Clean (ap to you)
```shell
make clean
```