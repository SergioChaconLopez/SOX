# Práctica: Gestión y Automatización de Servidores con Scripting en Bash

Esta práctica documenta paso a paso la automatización de tareas de mantenimiento, administración de usuarios y gestión de copias de seguridad en Linux mediante la creación de scripts en **Bash**. El reto se enmarca dentro de un encargo para la consultora EverPia Consulting.

---

## 1. Preparación del entorno de trabajo

Antes de empezar a programar, creamos un directorio específico (`UD6-Scripts`) para organizar nuestro entorno y generamos los archivos vacíos (`*.sh` y `README.md`) que contendrán los scripts solicitados para cada fase del proyecto.

![Creación del directorio de trabajo](img/page_1_X5.png)
![Creación de los archivos de script vacíos](img/page_1_X7.png)

---

## 2. Bloque 1: Scripts Básicos y Control de Flujo

El objetivo de esta fase es dominar las validaciones previas para evitar que los scripts fallen o se ejecuten en contextos incorrectos.

### Verificación de privilegios (`check_root.sh`)
Diseñamos un script que verifica si el usuario que lo ejecuta tiene permisos de superusuario (root) comprobando el UID. Si no es así, detiene la ejecución con código de error 1.
![Código del script check_root.sh](img/page_1_X8.png)

### Validación de parámetros y cálculo de espacio (`check_space.sh`)
Creamos un script que recibe la ruta de un directorio como argumento. Primero valida que el argumento se ha proporcionado, luego verifica que el directorio realmente exista y, finalmente, calcula su tamaño utilizando el comando `du`.
![Código del script check_space.sh](img/page_2_X11.png)

---

## 3. Bloque 2: Gestión de Usuarios y Grupos

En este bloque automatizamos el alta de usuarios en el sistema, pasando de la creación individual a la gestión masiva desde archivos.

### Creación de un usuario con validaciones (`crea_usuari.sh`)
Script que recibe por parámetro un nombre de usuario y una contraseña. Comprueba privilegios de root, valida la cantidad de argumentos y verifica silenciosamente (redirigiendo la salida a `/dev/null`) que el usuario no exista previamente antes de crearlo con `useradd` y asignarle la contraseña con `chpasswd`.
![Código del script crea_usuari.sh](img/page_3_X14.png)

### Alta masiva de usuarios desde archivo (`alta_massiva.sh`)
Automatiza la creación de cuentas leyendo un archivo de texto (`usuaris.txt`). Utiliza un bucle `while read` para procesar cada línea extrayendo el nombre de usuario y la contraseña (separados por `:`), apoyándose en una función interna para la validación y creación.
![Código del script alta_massiva.sh](img/page_4_X17.png)

El archivo `usuaris.txt` que utilizamos como entrada tiene el siguiente formato:
![Contenido del archivo usuaris.txt](img/page_8_X30.png)

---

## 4. Bloque 3: Automatización de Acciones y Mantenimiento

La fase final asume peticiones reales de clientes para el mantenimiento autónomo del servidor.

### Copias de seguridad automatizadas (`backup_servidor.sh`)
Script que recibe un directorio origen y uno de destino. Comprueba su existencia (y crea el destino si es necesario) para luego generar un archivo comprimido (`.tar.gz`). El nombre del archivo generado incluye dinámicamente la fecha y hora actual para evitar sobrescribir backups anteriores.
![Código del script backup_servidor.sh](img/page_5_X20.png)

### Mantenimiento del sistema y registros (`manteniment_sistema.sh`)
Script diseñado para ejecutarse de forma desatendida. Realiza dos tareas críticas: elimina archivos del directorio `/tmp` con más de 7 días de antigüedad y comprueba si el espacio ocupado en la partición raíz (`/`) supera el 80%. Toda la actividad se registra en un archivo de log (`/var/log/manteniment_sox.log`) con marcas de tiempo.
![Código del script manteniment_sistema.sh](img/page_6_X23.png)

---

## 5. Pruebas y Ejecución de los scripts

Una vez desarrollados, aplicamos permisos de ejecución y realizamos pruebas en la terminal de la máquina virtual para validar que todos los controles de error y las acciones funcionan como se espera.

Otorgamos permisos de ejecución de forma masiva:
```bash
chmod +x check_root.sh check_space.sh crea_usuari.sh alta_massiva.sh backup_servidor.sh manteniment_sistema.sh
```
![Aplicación de permisos de ejecución](img/page_8_X31.png)
![Listado final de scripts con permisos otorgados](img/page_8_X32.png)

Ejecutamos pruebas forzando errores (sin usar `sudo`, rutas inexistentes o usuarios duplicados) y verificamos la creación exitosa del backup y el registro del mantenimiento:
![Prueba de ejecución de check_root.sh sin y con sudo](img/page_9_X35.png)
![Prueba de ejecución de check_space.sh y crea_usuari.sh](img/page_9_X36.png)
![Prueba de ejecución de alta_massiva.sh y comprobación del directorio de backups](img/page_10_X39.png)
![Prueba de ejecución de manteniment_sistema.sh y lectura del log](img/page_11_X42.png)

## Documentación del repositorio (`README.md`)
Asimismo, se incluye el archivo `README.md` con las instrucciones de uso de todos los scripts del proyecto:
![Contenido del archivo README.md](img/page_7_X26.png)

## Integración con el programador de tareas (Cron)
Para automatizar completamente el mantenimiento, se añade la siguiente línea al crontab del usuario root, lo que ejecutará la limpieza y revisión de discos cada domingo a las 02:00 de la madrugada:
```bash
0 2 * * 0 /ruta/completa/manteniment_sistema.sh
```
