# Join local server by IP address

This plugin let you join any LAN server by typing its address and port.

It adds also a quick menu to join localhost at port 2351 (because port 2350 is already picked by the game [Why](https://wiki.trackmania.io/en/dedicated-server/Setup/Windows#:~:text=If%20you%20run%20the%20game%20on%20the%20same%20machine%20as%20the%20dedicated%20server(s)%2C%20you%20will%20need%20to%20increase%20the%20default%20ports%20by%201%2C%20so%20start%20with%202351%20and%205001%20respectively.))

![Window](./WindowScreen.png)

## Why ?

On Linux, the local servers list relies on LAN discovery (UDP broadcast/multicast). Under Wine (Proton, Bottles, etc.), this discovery traffic is not always delivered correctly to the game, so a dedicated server running on the same machine may not appear in the list even though it is reachable on the network.

A similar issue occurs when the server runs in a Docker container: by default Docker uses an isolated bridge network (commonly `172.17.0.0/16` or `172.18.0.0/16`), which is not visible to the host's LAN discovery mechanism. Even with the port published to the host (`-p 2350:2350`), the server is reachable by a direct connection to `IP:port`, but LAN discovery (UDP broadcast/multicast) does not cross the bridge boundary.
