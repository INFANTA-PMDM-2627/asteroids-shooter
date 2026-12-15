<div align="center">

# ☄️ Asteroids Shooter

**Sobrevive al campo de asteroides. Apunta, dispara y supera tu récord.**

[![Godot 4.8](https://img.shields.io/badge/Godot-4.8-478CBF?logo=godot-engine&logoColor=white)](https://godotengine.org/download/archive/4.8-stable/)
[![GDScript](https://img.shields.io/badge/lenguaje-GDScript-355570)](https://docs.godotengine.org/en/stable/tutorials/scripting/gdscript/)
[![Licencia MIT](https://img.shields.io/badge/licencia-MIT-36a269.svg)](LICENSE)
[![Estado](https://img.shields.io/badge/estado-prototipo%20jugable-f2a900)](docs/GDD.md)

</div>

> Proyecto 2D de acción arcade desarrollado con Godot. Esta página describe lo que ya funciona y enlaza el diseño, la arquitectura y el trabajo pendiente.

## ✨ El juego

Controla una nave en una arena horizontal, esquiva los asteroides que llegan desde la derecha y destrúyelos antes de que alcancen el límite izquierdo. Recoge el potenciador para despejar la pantalla y consigue la mayor puntuación posible.

### Bucle de juego

```mermaid
flowchart TD
    A[Esquivar y apuntar] --> B[Disparar]
    B --> C[Destruir asteroides]
    C --> D[Sumar puntos]
    D --> E{¿Colisión o límite?}
    E -- No --> A
    E -- Sí --> F[Game Over y reinicio]
```

### Controles

| Acción | Teclas |
|---|---|
| Mover la nave | Flechas o `W` `A` `S` `D` |
| Disparar | `Espacio` |
| Reiniciar tras Game Over | `Espacio` |

## 🚀 Empezar

1. Instala la versión estable **Godot 4.8** desde el [archivo oficial de versiones](https://godotengine.org/download/archive/4.8-stable/).
2. Clona el repositorio o descarga el código fuente.
3. En Godot, importa `project.godot` con **Importar** y abre el proyecto.
4. Pulsa **F5** para iniciar el juego configurado.

El proyecto usa GDScript y no requiere .NET ni complementos externos.

## 🕹️ Qué incluye esta versión

- Movimiento de la nave en ocho direcciones y disparo de láser.
- Asteroides grandes, medianos y pequeños con distinta velocidad y puntuación.
- Potenciador que destruye los asteroides activos al recogerlo.
- HUD de puntuación, pantalla de Game Over y reinicio rápido.
- Escenas reutilizables para nave, láser, asteroides, explosión y spawners.

| Asteroide | Velocidad configurada | Puntos por impacto |
|---|---:|---:|
| Grande | 300–400 px/s | 5 |
| Mediano | 250–350 px/s | 10 |
| Pequeño | 200–300 px/s | 15 |

## 🧭 Documentación

| Documento | Contenido |
|---|---|
| [GDD](docs/GDD.md) | Visión, reglas, bucle, requisitos y fases del juego |
| [Arquitectura](docs/ARCHITECTURE.md) | Escenas, scripts, grupos y responsabilidades |
| [Incidencias y backlog](docs/ISSUES.md) | Defectos observados con reproducción y criterios de aceptación |
| [Contribuir](CONTRIBUTING.md) | Flujo de trabajo para proponer y revisar cambios |
| [Créditos de recursos](ASSET_CREDITS.md) | Registro de sprites y tipografía incluidos |
| [Cambios](CHANGELOG.md) | Historial de mejoras del proyecto |
| [Licencia](LICENSE) | Licencia MIT del código y la documentación del proyecto |

## 🗂️ Estructura

| Directorio | Responsabilidad |
|---|---|
| `assets/` | Sprites y tipografía |
| `autoloads/` | Estado global de la partida |
| `resources/` | Recursos visuales reutilizables |
| `scenes/asteroids/` | Variantes y comportamiento de asteroides |
| `scenes/explosion/` | Efecto de destrucción |
| `scenes/laser/` | Proyectil |
| `scenes/main/` | Escena principal y límite de Game Over |
| `scenes/player/` | Nave y controles |
| `scenes/power_up/` | Potenciador de limpieza |
| `scenes/spawners/` | Aparición de asteroides y potenciadores |
| `scenes/ui/` | HUD y pantalla final |
| `docs/` | Diseño, arquitectura e incidencias |

## 🧰 Alcance y trabajo pendiente

El estado actual es un **prototipo jugable**, no una versión de lanzamiento. El [GDD](docs/GDD.md) separa las funciones implementadas de las propuestas. El [backlog](docs/ISSUES.md) documenta tres incidencias reproducibles que conviene resolver antes de ampliar el juego.

## 📄 Licencia y recursos

El código original y la documentación se publican bajo MIT. Los recursos gráficos y la tipografía necesitan una verificación de procedencia y licencia; consulta [ASSET_CREDITS.md](ASSET_CREDITS.md) antes de redistribuir un paquete del juego.
