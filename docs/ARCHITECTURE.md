# 🧩 Arquitectura del proyecto

## Vista general

La escena principal compone entidades independientes. `GameManager` es un autoload que conserva el estado global de la partida; los nodos de juego se comunican mediante grupos, señales de área y referencias a escenas.

```mermaid
flowchart TD
    A[Main: arena y HUD] --> B[Player: movimiento y disparo]
    A --> C[AsteroidSpawner]
    A --> D[PowerUpSpawner]
    B --> E[GameManager: puntuación y estado]
    C --> E
    D --> E
    E --> F[Game Over UI y reinicio]
```

## Escena principal

```mermaid
flowchart TD
    A[Main: Node2D] --> B[Background]
    A --> C[Player]
    A --> D[Walls]
    A --> E[AsteroidSpawner]
    A --> F[PowerUpSpawner]
    A --> G[GameOverTrigger]
    A --> H[UILayer]
    H --> I[HUD]
    H --> J[GameOverUI]
```

## Responsabilidades

| Ruta | Responsabilidad |
|---|---|
| `autoloads/game_manager.gd` | Puntuación, indicador de Game Over y recarga de la escena |
| `scenes/main/main.tscn` | Composición del fondo, nave, límites, spawners y UI |
| `scenes/main/game_over_trigger.gd` | Terminar la partida cuando un asteroide cruza el borde izquierdo |
| `scenes/player/player.gd` | Leer controles, mover la nave, crear láseres y responder a impactos |
| `scenes/laser/laser.gd` | Mover el proyectil, eliminarlo al impactar o salir de pantalla |
| `scenes/asteroids/asteroid.gd` | Movimiento, giro, puntuación por impacto y explosión |
| `scenes/spawners/asteroid_spawner.gd` | Elegir e instanciar una variante de asteroide |
| `scenes/spawners/power_up_spawner.gd` | Crear potenciadores a intervalos regulares |
| `scenes/power_up/power_up.gd` | Destruir asteroides al recoger el potenciador |
| `scenes/ui/hud/score_label.gd` | Presentar la puntuación actual |
| `scenes/ui/game_over/game_over_ui.gd` | Presentar el resultado final |

## Comunicación y configuración

- **Autoload:** `GameManager` se registra en `project.godot` y es accesible desde las escenas.
- **Grupos:** `asteroids`, `laser` y `player` identifican las áreas que participan en colisiones.
- **Input Map:** `up`, `down`, `left`, `right` y `shoot` definen los controles; sus teclas se editan en `Project > Project Settings > Input Map`.
- **Escenas exportadas:** el jugador recibe la escena del láser y cada asteroide recibe la escena de explosión mediante propiedades exportadas.
- **Señales:** `area_entered`, `timeout` y `screen_exited` conectan colisiones, spawners y limpieza de proyectiles.

## Flujo de estado

El estado se representa actualmente con `GameManager.is_game_over` y la puntuación en `GameManager.score`. El jugador y los spawners consultan el indicador; la UI consulta puntuación y estado. El indicador no congela todos los nodos activos: la gestión del estado final está registrada en [ISSUES.md](ISSUES.md).

## Convenciones para ampliar el proyecto

1. Añadir entidades como escenas reutilizables dentro de `scenes/`.
2. Mantener el comportamiento local en el script de la entidad y conectar señales desde su escena cuando sea posible.
3. Usar grupos con nombres consistentes para detectar tipos de áreas.
4. Mantener las reglas de puntuación y estado global en un único punto.
5. Si un cambio modifica los controles o las reglas, actualizar `README.md` y `docs/GDD.md` en el mismo cambio.

## Deuda técnica registrada

- El spawner de asteroides no retorna después de detener su temporizador en Game Over.
- Los objetos que ya están activos siguen procesándose tras finalizar la partida.
- El vector diagonal no está normalizado.

Los pasos de reproducción y criterios de aceptación están en [ISSUES.md](ISSUES.md).
