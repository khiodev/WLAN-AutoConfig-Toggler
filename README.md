# WLAN-AutoConfig-Toggler
A very simple batch file that checks if your auto config logic is enabled for the WIFI interface.

# How to use
Simply download and run, It does ask for admin permissions since changing the auto config settings using netsh requires admin rights.
Do keep in mind that when you try to search for new WIFI connections they may not appear, To fix this just run the same .bat file and it enables the auto config again.

# Common Issues
Sometimes the interface name may be different on your PC so to find the correct name run command prompt and type ``netsh wlan show interfaces`` then at the top you should see your wlan interface name, simply edit the .bat file and replace "Wi-Fi" with the name you got.

# What it does
Helps improve network performance in games like Valorant or CS2 but disabling WIFI checks in the background.

# Why I made this
When I'm playing video games such as Valorant I usually get ping spikes out nowhere every few seconds, and a main reason behind it is windows actively searching for WIFI networks around you when you don't need them at all.
