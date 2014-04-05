Descripción general de ELL-i. Esta descripción está orientada a desarrolladores, que crean nuevas aplicaciones utilizando el sistema de ELL-i.

# Sistema

ELL-i es un sistema de control computacional distribuido. Nodos controladores se pueden programar y extender libremente. Los nodos se comunican unos con otros utilizando IP sobre Ethernet. Sistemas externos pueden contactarse a ELL-i a través de Ethernet o utilizando un nodo de ELL-i programado como traductor de protocolos.

La arquitectura de sistema de los nodos de ELL-i está basada en la plataforma de prototipado electrónico de código abierto [Arduino] (http://arduino.cc/es/).   

ELL-i permite administrar y controlar tanto sensores como actuadores. ELL-i también se puede utilizar como fuente de poder para diversos equipos eléctricos.

ELL-i consiste en una serie de placas de desarrollo y software. ELL-duino es la primera versión de las placas de desarrollo. 

# Hardware

Los nodos de sistema de ELL-i reciben electricidad a través de la línea de comunicación Ethernet, usando el estándar conocido como "Power over Ethernet". Esto significa una topología simple de cableado con hasta 100m de distancia soportada. Ethernet está aislado galvánicamente y permite una rápida comunicación bidireccional. Un nodo puede implementar diferentes roles, tales como entrada, salida, comunicación, interfaces humano-computador, control de actuadores y otras funciones. 

Los nodos actualmente implementados son:

- Plataforma de desarrollo ELL-duino - una placa de desarrollo compatible con [Arduino Due](http://arduino.cc/en/Main/arduinoBoardDue) con interfaz para shields.

Nodos y shields planificados:

1. Mini Ell-i
   un nodo ELL-i del tamaño de una caja de fósforos con construcción tipo sandwich

2. Motor shield
   un puente inversor de tres fases usando PoE o una fuente de poder DC externa

3. Legacy electricity shield
   una placa ópticamente aislada para sensar y controlar electricidad estándar de 240/400VAC

4. LED shield
   una fuente de poder multicanal para controlar power leds usando PoE

5. Fluorescent shield
   una placa para controlar lámparas fluorescentes, ya que la mejor rendición de color es provista por ellas

# Software

El sistema ELL-i se programa con C usando nuestra versión modificada de [Arduino IDE](http://arduino.cc/es/main/software) o directamente con otras herramientas de desarrollo. Los programas se pueden instalar en los nodos ELL-i con un programador especial que también funciona como un depurador remoto. 

El entorno de ejecucipón de ELL-i se compone de dos partes: 1) Motor de ejecución Arduino (la plataforma de software, modificada solamente por la comunidad Arduino) y 2) un motor de ejecución específico para ELL-i, el cual lo modifica la comunidad de desarrollo de ELL-i. El motor de ejecución de ELL-i se divide además en módulos: Arduino API (ardelli), Sistema y variantes (ellduino, baselli, flolelli,..). El más reciente motor de ejecución para ELL-i se mantiene en github.

Actualmente el runtime de ELL-i soporta ethernet e IP solamente cuando se programa directamente en C. Soporte completo para el hardware de ELL-i a través del IDE de Arduino se encuentra en proceso.

# Herramientas

El entorno de desarrollo ELL-duino es compatible con la mayoría de los shields para Arduino y Arduino Mega. Estos shields eliminan una gran cantidad de trabajo al desarrollar electrónica, transformando el desarrollo de nodos en una actividad modular. Nuestro objetivo es proveer soporte a la mayor cantidad de shields posibles y aumentar las opciones construyendo shields adicionales relacionados a tareas de control como traductores de protocolo, entrada/salida, motores y fuentes de poder.

El sistema se puede programar utilizando el IDE de Arduino. Estas características hacen que sea una plataforma fácil y rápida de empezar para desarrolladores. Para desarrolladores avanzados, recomendamos utilizar cualquier editor de código y un sistema de control de versiones como git. Esto permite una distribución ágil de los procesos de desarrollo y permite compartir trabajo entre proyectos.

#Sobre el sistema ELL-duino 

La placa ELL-duino está basada en el procesador STM32 cortex M0. Es parecida al Arduino Due y Mega.

El [Entorno de desarrollo ELL-duino](https://github.com/Ell-i/Hackathon/wiki/Ellduino-development-environment) consiste en la placa de desarrollo ELL-duino, y la extensión de ELL-duino al IDE de Arduino. 

Los conectores de expansión de ELL-duino son compatibles con Arduino Due.

La referencia en español para Arduino está disponible en [http://arduino.cc/es/Reference/HomePage](http://arduino.cc/es/Reference/HomePage)