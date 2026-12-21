<div align="center">

# Teseo Engine

**Motor gráfico 3D con editor visual, escrito en Rust y wgpu.**

[![Descargar](https://img.shields.io/github/v/release/Dainoco10/teseo-engine-descargas?label=descargar&color=2ea44f)](https://github.com/Dainoco10/teseo-engine-descargas/releases/latest)
![Plataforma](https://img.shields.io/badge/descarga-Windows%2010%2F11%20(64%20bits)-0078D6)
![Rust](https://img.shields.io/badge/Rust-wgpu-CE412B)
![Scripts](https://img.shields.io/badge/scripts-Lua%205.4-2C2D72)
![Estado](https://img.shields.io/badge/estado-en%20desarrollo-orange)

![Atardecer sobre un lago, bosque y montañas, generado por el motor](media/atardecer.jpg)

[Descargar](#descargar-y-probar) · [Capturas](#capturas) · [Vídeos](#vídeos) · [Qué hace](#qué-hace) · [Tecnología](#tecnología) · [English](#english-summary)

</div>

> [!IMPORTANT]
> **La versión que se descarga aquí no es la más reciente.** Es la **v0.28.16**, publicada el
> 6 de diciembre de 2026. El desarrollo sigue en un repositorio privado y el motor ya tiene
> cambios notables que todavía no están en este paquete: ver
> [Lo que viene](#lo-que-viene-en-la-próxima-versión).

## Qué es

Teseo Engine es un motor para crear juegos 3D. Los mundos se arman con el ratón en un editor
visual, los objetos cobran vida con componentes y la lógica del juego se programa en **Lua**.
Cada juego se puede exportar como una aplicación independiente, sin el editor.

Este repositorio es la **página pública y de descargas** del proyecto: contiene el programa ya
compilado, capturas, vídeos y un ejemplo de scripts. El código fuente del motor es privado.

## Descargar y probar

**Requisitos:** Windows 10 u 11 de 64 bits, tarjeta gráfica con DirectX 12 o Vulkan y 8 GB de
memoria.

1. Entra en **[la última versión](https://github.com/Dainoco10/teseo-engine-descargas/releases/latest)**
   y, en *Assets*, descarga **`TeseoEngine-0.28.16-windows.zip`** (unos 14 MB).
   Los archivos *Source code* que GitHub añade solos no son el programa.
2. Clic derecho sobre el `.zip` › **Extraer todo**. No lo abras desde dentro del `.zip`.
3. Abre la carpeta **Teseo Engine** y haz doble clic en **`Teseo Engine.exe`**.
4. Si avisa de que falta `VCRUNTIME140.dll`, instala el
   [paquete de Visual C++ de Microsoft (x64)](https://aka.ms/vs/17/release/vc_redist.x64.exe) y
   vuelve a abrirlo. Muchos equipos ya lo tienen.
5. Si Windows muestra «Windows protegió su PC», pulsa **Más información › Ejecutar de todas
   formas**. Aparece porque el programa todavía no tiene firma digital.

<details>
<summary>Comprobar que la descarga es la original (opcional)</summary>

En PowerShell, dentro de la carpeta donde descargaste el archivo:

```powershell
Get-FileHash .\TeseoEngine-0.28.16-windows.zip -Algorithm SHA256
```

Debe dar:

```text
096728cdc1cd858c07baf0241abab6e81493cb753289e8dae37653aaf78d30f1
```

</details>

### Probarlo en dos minutos

1. Pulsa **Nuevo proyecto**, ponle un nombre y pulsa **Crear y abrir**.
2. En la ventana de bienvenida elige **Abrir el juego de ejemplo**. Si no aparece, está en el
   menú del proyecto (arriba a la izquierda) › **Bienvenida y guía**.
3. Pulsa **Play** y haz clic en la vista del juego. El objetivo es recoger las 8 monedas.

| Tecla | Acción |
|---|---|
| `W` `A` `S` `D` | Moverse |
| Ratón | Mirar |
| `Shift` | Correr |
| `Espacio` | Saltar |
| `Esc` | Soltar el ratón |

Para ver el terreno natural, en el panel **Mundo** cambia *terreno* de **Plano** a **Natural** y
prueba a mover la *hora* y el *clima*.

## Capturas

| Editor visual | Editor de Lua integrado |
|---|---|
| ![Editor con jerarquía, escena, inspector y archivos](media/editor.png) | ![Editor de código Lua dentro del motor](media/editor-lua.png) |

| Mañana despejada | Nieve |
|---|---|
| ![Lago, bosque y montañas por la mañana](media/lago.jpg) | ![Bosque nevado](media/nieve.jpg) |

| Lluvia | Juego de ejemplo |
|---|---|
| ![Paisaje con lluvia](media/lluvia.jpg) | ![Juego de ejemplo en marcha](media/juego.jpg) |

## Vídeos

**Mundo abierto: terreno, bosque, agua y paso de las horas** · [ver en MP4](media/mundo-abierto.mp4)

![Vuelo sobre el lago mientras pasa el día](media/mundo-abierto.gif)

**Juego de ejemplo: monedas, contador en pantalla y puerta automática** · [ver en MP4](media/juego-de-ejemplo.mp4)

![Recorrido por el juego de ejemplo](media/juego-de-ejemplo.gif)

<sub>Todas las imágenes salen del propio motor (v0.28.16), solo con contenido que genera él mismo,
sin modelos de terceros. Los vídeos se renderizaron fotograma a fotograma en un equipo sin tarjeta
gráfica, con un recorrido automático: muestran el aspecto, no el rendimiento.</sub>

## Qué hace

| Área | Funciones |
|---|---|
| **Gráficos** | Iluminación HDR con atmósfera física, materiales PBR, sombras del sol en cascadas, luces con sombra, oclusión ambiental, bloom, rayos de sol, reflejos, tonemapping ACES, antialiasing MSAA y AMD FSR 1 |
| **Mundo abierto** | Terreno por bloques que se cargan en segundo plano, brochas para esculpir y pintar, bosques y pasto con viento, niveles de detalle automáticos |
| **Agua y clima** | Mar, lagos y ríos con corriente; lluvia que moja, nieve que se acumula, tormentas, nubes y ciclo de día y noche |
| **Física** | Cuerpos que chocan, caen y flotan; destrucción de objetos en pedazos de Voronoi, con estructuras que se derrumban |
| **Personajes** | Animación por esqueleto en GPU, animador por estados, adaptación de animaciones entre esqueletos distintos y pies que se apoyan en el suelo (IK) |
| **Vehículos** | Autos, motos, barcos, aviones y helicópteros |
| **IA** | Animales y personajes con comportamientos propios y búsqueda de rutas (A*) |
| **Sonido** | Audio 3D con paredes que apagan el sonido, eco del lugar y efecto Doppler |
| **Editor** | Jerarquía, inspector, prefabs, varias escenas, deshacer y rehacer, diseñador de interfaces, editor de Lua y consola de errores |
| **Importar** | FBX, OBJ, glTF/GLB y paquetes `.unitypackage` y `.zip` |
| **Exportar** | El juego como aplicación independiente, sin el editor |

## Programar en Lua

Un script completo del juego de ejemplo. La moneda tiene una zona alrededor y el motor llama a
`al_entrar` cuando alguien la pisa:

```lua
function al_entrar(quien)
    juego.monedas = juego.monedas + 1
    self:borrar()
end
```

Los scripts se recargan en vivo al guardarlos, sin reiniciar el juego. En [`ejemplos/`](ejemplos)
están los dos scripts de ese juego.

## Tecnología

| Parte | Con qué está hecho |
|---|---|
| Lenguaje | Rust (unas 100 000 líneas, pruebas incluidas) |
| Gráficos | wgpu y shaders propios en WGSL (DirectX 12 y Vulkan en Windows, Metal en macOS, Vulkan en Linux) |
| Física | rapier3d, con vehículos, vuelo, flotación y destrucción propios |
| Scripts | Lua 5.4 (mlua) |
| Interfaz del editor | egui |
| Sonido | kira |
| Integración continua | GitHub Actions: compila, pasa las pruebas y publica aquí el paquete de Windows |

## Lo que viene en la próxima versión

Ya está en desarrollo y **no** se incluye en la descarga actual:

- **Trepar y parkour**: saltar obstáculos, subir bordes, colgarse de cornisas y trepar.
- **Manos y piernas con IK**: se ajustan al borde real sin atravesar la pared.
- **Rendimiento**: escenas con miles de copias mucho más rápidas y destrucción sin tirones.
- **Nieve mejorada**: se acumula sobre lo más alto y no atraviesa pisos ni techos.
- **Mejor diagnóstico**: avisos de tirones y registro de fallos que se conserva entre sesiones.

## Estado del proyecto

En desarrollo activo. Es una versión de prueba: puede tener errores y cambiar entre versiones.
Las novedades de cada una están en [Releases](https://github.com/Dainoco10/teseo-engine-descargas/releases).
Si algo falla, cuéntalo en [Issues](https://github.com/Dainoco10/teseo-engine-descargas/issues)
con lo que hacías, lo que pasó y tu tarjeta gráfica.

## English summary

**Teseo Engine** is a 3D game engine with a visual editor, written in **Rust** on top of **wgpu**.
It features HDR/PBR rendering, open-world terrain streaming, water and dynamic weather, physics
and destruction, skeletal animation with IK, vehicles, AI, 3D audio, Lua 5.4 scripting with live
reload, and standalone game export. The editor interface is in Spanish.

**To try it (Windows 10/11, 64-bit):** download the `.zip` from the
[latest release](https://github.com/Dainoco10/teseo-engine-descargas/releases/latest), extract it
and run `Teseo Engine.exe`. The build is unsigned, so SmartScreen may require
*More info › Run anyway*; if `VCRUNTIME140.dll` is missing, install the
[Microsoft Visual C++ x64 redistributable](https://aka.ms/vs/17/release/vc_redist.x64.exe).

**The public build (v0.28.16) is a few weeks behind**: the engine has changed noticeably since then. The source code is private.

## Licencia

Teseo Engine © 2026 sus autores. Todos los derechos reservados: no es software de código abierto.
Las librerías de terceros conservan sus licencias, reunidas en el `LICENCIAS.txt` que va dentro de
la descarga.
