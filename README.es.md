![HANDS-ON por Dumstain. Hecho sobre KisakCOD VR, de jplakon, y KisakCOD, de SwagSoftware. Proyecto de fans, gratuito y no oficial. Necesitas tu propia copia del juego.](docs/banner.jpg)

# HANDS-ON

Mejora de interacción con las manos para **KisakCOD VR**. En 2007 recargar era una tecla; aquí son tus manos.

[Read it in English](README.md)

> Proyecto de fans, no oficial y gratuito. Sin relación con Activision, Infinity Ward ni Meta, ni aprobado por ellos.
> No incluye archivos del juego ni descarga nada por ti. Necesitas tu propia copia del juego original de PC de 2007.

## Primero, los créditos

- **[KisakCOD VR](https://github.com/jplakon/CallOfDuty4_VR)**, de jplakon: el mod sobre el que está hecho este. Todo lo
  que permite jugar la campaña en VR es su trabajo.
- **KisakCOD**, de SwagSoftware: el proyecto del motor que hay debajo.
- HANDS-ON, por Dumstain, es un conjunto de cambios sobre KisakCOD VR `v0.10.0-beta.19`, con la misma licencia (GPL-3.0).

Si te gusta, agradéceles primero a ellos. Los problemas de HANDS-ON se reportan aquí, no en su repositorio.

## Qué cambia

<img src="docs/reload.jpg" width="49%" alt="La mano izquierda mete un cargador nuevo"> <img src="docs/gunship.jpg" width="49%" alt="Las dos manos en el tablero del avión">

**Armas.** Suelta el cargador con A, toma uno nuevo de tu cadera izquierda, mételo y jala tú el cerrojo o la corredera.
Las escopetas se cargan cartucho por cartucho y se bombean a mano. Mantén A si prefieres la recarga automática. Rifle al
hombro, pistola en la cadera, C4 y claymore en el lado izquierdo del pecho. Las armas a dos manos son firmes y pesan.
La mira telescópica ya no desaparece y conserva su aumento.

**Tú.** Brazos completos y dedos que siguen a los tuyos. Brújula, salud y granadas en la muñeca izquierda; munición junto
al arma. Vibración en cada acción. Si el juego te mueve (coche, helicóptero), tu asiento se queda donde lo dejaste.

**Misiones.** «Muerte desde arriba» se juega desde dentro del avión: interruptores para los cañones, la vista térmica y las
luces, y una palanca que se toma con la mano. Las pantallas de carga y el menú son salas donde estás de pie, con la
película en su pantalla. Los menús se usan apuntando.

**Imagen.** Vuelve el resplandor original del juego, cada ojo tiene su sol y sus destellos, y el piso lejano no se borra.

**Arreglos a la base.** Cuelgue de la tarjeta gráfica con sombras, saltos de cámara de un cuadro, colores de arcoíris en
modelos, compañeros que atraviesan paredes, huecos que parpadean y marcas de bala que parpadeaban en un ojo. Van
aparte, un tema por parche, para que el proyecto original pueda tomarlos: [`patches/small-fixes`](patches/small-fixes).

Los textos salen en español o en inglés, según el idioma del juego.

## Cómo se juega

Con los botones de fábrica de KisakCOD VR en los controles Quest Touch, para diestros:

[![Lámina de controles: qué hace cada botón, los lugares de tu cuerpo a los que llevas la mano y la recarga a mano en cuatro pasos. La tabla de abajo da los detalles.](docs/controles.jpg)](docs/controles.jpg)

| Para | Haz esto |
|---|---|
| Recargar | **A** suelta el cargador. Toma uno nuevo de tu cadera izquierda con el agarre izquierdo y mételo en el arma. Si estaba vacía, jala el cerrojo o la corredera. Si mejor mantienes **A**, recarga sola |
| Cargar la escopeta | **A** la abre. Toma cartuchos de tu cadera izquierda y mételos uno por uno |
| Cambiar de arma | Agarre derecho en tu hombro derecho (rifle) o en tu cadera derecha (pistola), o pulsa **Y** |
| Usar el C4 | Agarre derecho en el lado izquierdo de tu pecho. El gatillo izquierdo o **A** lo lanza, el gatillo derecho lo detona y con **Y** vuelves a tu arma |
| Poner una claymore | Tómala del mismo lugar y pulsa el gatillo derecho |
| Pedir apoyo aéreo | Cuando la misión te lo da: tómalo del mismo lugar, apunta al objetivo y pulsa el gatillo derecho |
| Lanzar una granada | Agarre izquierdo en tu cadera izquierda, o en la derecha para aturdidoras y humo. Lánzala y suelta |
| Ponerte la visión nocturna | Agarre izquierdo arriba de tu cabeza y baja la mano. Hacia arriba te la quitas |
| Apuntar | Lleva la mira a tu ojo. Con la otra mano en el arma tiembla menos |
| Usar el Javelin o el Stinger | Lleva la lente, que está en la caja a la izquierda del tubo, a tu ojo derecho: se abre la mira. Tu mano queda a la derecha de tu cara. Mantén un recuadro verde en el centro unos dos segundos, hasta que se queden la cruz blanca y **LOCK**, y pulsa el gatillo derecho |
| Disparar desde el avión | Toca los botones de la mesa para cambiar de cañón, toma la palanca para mover la vista y dispara con el gatillo derecho |

## Instalar

1. Instala el juego original de Steam y abre una vez su modo de un jugador.
2. Instala **KisakCOD VR v0.10.0-beta.19** desde [su propia página](https://github.com/jplakon/CallOfDuty4_VR/releases/tag/v0.10.0-beta.19).
3. Baja el zip de HANDS-ON de [las publicaciones de este repositorio](https://github.com/Dumstain/kisakcod-vr-hands-on/releases), descomprímelo donde quieras y abre `Install.bat`.

Windows puede avisarte porque el archivo no está firmado: antes puedes leer `installer/HandsOn.ps1`, es corto.

`Install.bat` encuentra el juego, comprueba que `KisakCOD-sp.exe` sea el oficial (SHA-256), guarda una copia en
`HANDS-ON-backup` y le aplica el cambio con una herramienta que ya trae Windows. `Uninstall.bat` regresa el archivo
oficial. No toca tus partidas ni tus ajustes.

Actualizar o reparar KisakCOD VR vuelve a poner su archivo: abre `Install.bat` otra vez. Cada versión de HANDS-ON es para
una versión exacta de KisakCOD VR, y su número lo dice: `beta.19-1`, `beta.19-2`…

## Ajustes

Todo viene encendido. Para apagar algo, agrega una línea a `VR-User-Settings.bat` en la carpeta del juego, por ejemplo
`set "KISAK_VR_SHOTGUN_HANDS=0"`. Con `KISAK_VR_IMPROVEMENTS=0` se apaga todo de golpe. La lista completa está en
[SETTINGS.md](SETTINGS.md).

## Límites conocidos

- Solo la campaña: ni multijugador ni LAN.
- Probado en una sola PC (RTX 4060 Laptop) con un Quest 3S por Virtual Desktop. Otros visores deberían funcionar igual que
  con KisakCOD VR, pero nadie los ha probado todavía.
- Jugadas con el visor hasta ahora: F.N.G., Crew Expendable, The Coup, Blackout, All Ghillied Up, casi toda One Shot, One
  Kill y The Bog hasta llegar al Javelin. Las demás misiones, incluida la del avión, solo se abrieron y se probaron una por
  una con un visor simulado. Lo mismo la nueva mira del Javelin y del Stinger.
- Las escaleras de mano son incómodas: cuesta más trabajo subirlas del que debería.
- En One Shot, One Kill la vista se puede meter bajo el suelo un momento al cargar a MacMillan.
- Las versiones anteriores se congelaban antes de la presentación más o menos una de cada veinticinco veces. En los últimos
  cien arranques no pasó, pero no se encontró la causa: si ocurre, cierra `KisakCOD-sp.exe` en el Administrador de tareas y
  vuelve a abrir.
- La cabina del avión y las salas de carga son una representación propia, no la copia de un avión real.

## Compilarlo

El código es KisakCOD VR en la etiqueta `v0.10.0-beta.19` más los parches de [`patches`](patches), en orden (los comandos
están en el [README en inglés](README.md#build-it-yourself)).

## Licencia

GPL-3.0, como KisakCOD VR. El código se escribió con Claude Code.

El juego, su nombre y su arte son de sus dueños. Si tienes derechos sobre algo de aquí, abre un aviso en Issues y se atenderá de
inmediato.
