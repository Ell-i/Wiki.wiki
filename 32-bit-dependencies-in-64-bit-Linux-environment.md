# 32-bit dependencies

To customize, build and install 32-bit packages in Linux, you may need the following dependencies/Linux packages and i386 libraries:

- build-essential
- gcc-multilib
- gcc-4.8-multilib
- g++-multilib
- g++-4.8-multilib
- lib32z1 
- lib32ncurses5 
- lib32bz2-1.0
- libc6-dev
- libgmp-dev
- libmpfr-dev
- libmpc-dev 

These can be installed either using GUI ***Synaptic Package Manager*** or ***Command Line Interface (CLI)***. The ***CLI*** uses ***apt-get install*** under ***Linux***. The ***apt-get install*** can be used in terminal/bash login session as: ***sudo apt-get install package-name***.

```
sudo apt-get install build-essential gcc-multilib gcc-4.8-multilib g++-multilib g++-4.8-multilib lib32z1 lib32ncurses5 lib32bz2-1.0 libc6-dev libgmp-dev libmpfr-dev libmpc-dev
```

The i386 libraries can be installed using dpkg:

```
sudo dpkg --add-architecture i386
```

