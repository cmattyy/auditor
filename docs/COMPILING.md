# Requirements

- [Haxe](https://haxe.org/)
- [Git](https://git-scm.com/)

# Platform specific setup

- For Windows, download the [Visual Studio Build Tools](https://aka.ms/vs/17/release/vs_BuildTools.exe)
    - When prompted, select "Individual Components" and make sure to download the following:
    - MSVC v143 VS 2022 C++ x64/x86 build tools
    - Windows 10/11 SDK

- Mac: [`lime setup mac` Documentation](https://lime.openfl.org/docs/advanced-setup/macos/)

- Linux: [`lime setup linux` Documentation](https://lime.openfl.org/docs/advanced-setup/linux/)
    - One of Funkin's dependencies uses libVLC, which requires you to install some development packages to be able to compile.
      Command for Ubuntu/Debian-based systems: `sudo apt install libvlc-dev libvlccore-dev libvlccore9`, and for other distros, please refer to [hxvlc's documentation](https://github.com/MAJigsaw77/hxvlc?tab=readme-ov-file#dependencies).

- HTML5: Compiles without any extra setup.

# Compiling

1. Download the source code
    - Click the `<> Code` button and then `Download ZIP`

2. Unzip the source code into a folder of your choosing

3. Open the folder in a terminal

4. Run `haxelib --global install hmm`
    - This will install the [Haxe Module Manager (HMM)](https://lib.haxe.org/p/hmm/) library, which is used to manage this projects libraries

5. `haxelib --global run hmm setup`
    - This will setup the `hmm` alias so you don't have to run `haxelib --global run hmm _` every time

6. Run `hmm install` to install all the haxelibs of the current branch

7. Run `haxelib run lime setup`
    - This will setup the `lime` alias

8. Run `lime test <PLATFORM>`
    - `<PLATFORM>` can be `windows`, `linux`, `mac`, or `html5`

9. (DESKTOP ONLY) Wait for the `hxcpp` popup and type `y` into the terminal and press enter
    - This popup is caused by the project using a git version of `hxcpp` and thus the CLI tool needs to be rebuilt

# Troubleshooting

- Any output containing `WARNING` or `(WDeprecated)`
    - Will not disrupt compilation and can be safely ignored.

- `This version of hxcpp` ... `Would you like to do this now [y/n]`
    - Type "y" into the console and press Enter.
    - This popup is caused by the project using a git version of `hxcpp` and thus the CLI tool needs to be rebuilt
