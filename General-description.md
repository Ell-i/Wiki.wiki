General description of Ell-i system

# System

Ell-i is a distributed computer control system. Controller nodes are freely programmable so as to facilitate easy adoptation of different control topologies. Nodes communicate with each other via Ethernet. External systems may connect to Ell-i system via Ethernet or through an Ell-i node acting as protocol translator.

# Hardware

Ell-i system nodes are powered from the Ethernet communication line using standard Power over Ethernet. This means a simple cabling topology with up to 100m link leg distance. Ethernet is galvanically isolated and allows for wideband bidirectional communication. A node may implement different roles such as input, output, communication, human-machine-interface, actuator control or other functions.

Currently implemented nodes are:

- Ell-duino development platform - a roughly Arduino Due compatible devboard with shield interface


# Software

Ell-i software is programmed in C using either Arduino IDE or your favorite code editing tools. Software is downloaded to Ell-i nodes via a special programmer that acts also as a remote debugger.

# Tools

Hammertime.