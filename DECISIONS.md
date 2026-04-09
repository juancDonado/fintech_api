Se implementó una arquitectura orientada a servicios siguiendo un enfoque de *Screaming Architecture*, con los proveedores desacoplados de la lógica principal del sistema.

Se utilizó el patrón **Strategy**, apoyado con adaptadores, para encapsular la lógica de cada proveedor y manejar sus diferencias de forma independiente.

Para asegurar la escalabilidad, se aplicó el principio **Open/Closed**, permitiendo que el sistema esté abierto a extensión pero cerrado a modificación. Esto significa que al agregar un nuevo proveedor no es necesario modificar la lógica existente, evitando afectar el comportamiento actual del sistema.
