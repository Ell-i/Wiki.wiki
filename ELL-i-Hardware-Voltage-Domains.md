## Typical power domains in an ELL-i system

### Mains power

### Raw PoE

This is the Ethernet cable voltage domain, having a negative and positive.  In standard PoE, this should be floating in respect to anything else, so there is no ground.  Thus, we are referring to these voltages as the raw PoE positive and raw PoE negative.

### Cooked PoE

This is the PoE voltage domain, after the PoE physical layer controller on the [PoE PD board].  Either the positive rail or the negative rail of the cooked PoE is usually directly galvanically connected to the the raw PoE.  The other rail is switched through a power-FET, controlled by the PoE physical layer controller.

Note that in some cases the Cooked PoE may actually come from an external 48VDC power supply, and not from PoE.  This case is TBD.

### Raw digital

This is the (somewhat) unregulated digital +5V voltage generated at the [PoE PD board].

### MCU domains

These are the regulated digital supply voltages for the various MCUs, including the ELL-i MCUs (Baselli or Flotelli), the RasPi MCU, and TinyDuino MCU.

These are the most commonly discussed voltage domains, when developing any electronics that are in any way related to an MCU.  Potentials in this domain are usually named as GND, GNDA, VSS, VSSA, VCC, VDD, VDDA, VCCA, VREF, and so on.  Some of these might have a voltage in the calling name: +5VCC or +3.3VCC.  If a voltage is discussed without naming the voltage domain, this is the usual suspect domain.  We really should be explicit, but we’re only human.

### Load side

This is a new name for us and might change in near future.  For example, the current power LED buck converter is designed to live here.  As a special case, the load side domain is galvanically connected to both the cooked PoE and the ELL-i MCU domains.  

The isolate properties do vary from an application to application.  For emancipating developers, to reliably design reasonable circuits, we need to provide clear learning material, for all levels of understanding.  For all devices that are not completely encased, the load side domain **must** to be completely isolated from raw and cooked PoE domains.  It might be connected to the MCU domain, but it does not need to be.

### Debug USB

This is a special case for the Arduelli board.  The debugging USB interface is galvanically connected to the computer used when debugging.  

We really do need to protect that USB port as our system provides all too easy ways to completely destroy the port or even an entire motherboard.  Here we **must** provide communication through an isolation barrier. 

For easy unbricking, we can provide an easy way to galvanically connect the debugging USB power rails to the MCU domain power rails. This needs to be labelled clearly as something not to do with light heart.
