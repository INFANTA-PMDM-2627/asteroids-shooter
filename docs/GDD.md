# 📘 Game Design Document

> **Estado del documento:** diseño inicial del prototipo. Las tablas distinguen el comportamiento presente de las propuestas para evitar presentar trabajo futuro como una función terminada.

## 1. Ficha del juego

| Campo | Definición |
|---|---|
| Título | Asteroids Shooter |
| Género | Acción arcade 2D · supervivencia y puntuación |
| Plataforma objetivo | PC; teclado |
| Jugadores | 1 |
| Motor | Godot 4.8 estable |
| Tecnología | GDScript · escenas 2D |
| Estado | Prototipo jugable |
| Sesión objetivo | Partidas cortas, reiniciables al instante |

## 2. Visión

El jugador pilota una nave en un corredor espacial, evita rocas que cruzan la pantalla y las destruye con disparos. La partida busca ofrecer controles inmediatos, lectura clara de los peligros y una puntuación fácil de comparar entre intentos.

### Pilares de diseño

1. **Respuesta inmediata:** movimiento, disparo y reinicio se activan con controles sencillos.
2. **Riesgo legible:** los asteroides avanzan de derecha a izquierda y su tamaño anticipa su valor.
3. **Partidas breves:** el jugador entiende el objetivo sin tutorial y puede volver a empezar con una tecla.
4. **Código ampliable:** las entidades se construyen como escenas separadas para que nuevas variantes no requieran rehacer el juego.

## 3. Público y experiencia

Juego arcade para quien quiera una partida individual rápida. La experiencia pasa de una fase inicial de familiarización a una presión creciente por la acumulación de amenazas. La versión actual aún no implementa dificultad progresiva: la presión depende del ritmo fijo de aparición y de los objetos que permanecen en pantalla.

## 4. Bucle principal

```mermaid
flowchart TD
    A[Iniciar partida] --> B[Moverse y esquivar]
    B --> C[Disparar a los asteroides]
    C --> D[Destruir y sumar puntuación]
    D --> E{¿La nave colisiona o una roca cruza el límite?}
    E -- No --> B
    E -- Sí --> F[Mostrar puntuación final]
    F --> G[Espacio: reiniciar]
    G --> A
```

## 5. Reglas de juego implementadas

### Nave y controles

- La nave se mueve en horizontal y vertical con flechas o `W` `A` `S` `D`.
- `Espacio` crea un láser orientado hacia la derecha.
- El movimiento está limitado por los bordes físicos de la arena.
- Al tocar un asteroide, la partida pasa a Game Over y la nave desaparece.

### Asteroides y puntuación

- El spawner principal selecciona una de tres escenas y coloca la roca en una altura aleatoria.
- Las rocas se desplazan de derecha a izquierda y giran con una velocidad aleatoria.
- Un láser destruye una roca y suma su valor configurado.
- Si una roca alcanza el `GameOverTrigger` del borde izquierdo, termina la partida.

| Tamaño | Velocidad (px/s) | Puntos |
|---|---:|---:|
| Grande | 300–400 | 5 |
| Mediano | 250–350 | 10 |
| Pequeño | 200–300 | 15 |

### Potenciador

- Aparece mediante un temporizador con intervalo de 10 segundos.
- Al recogerlo, destruye los asteroides activos de la escena.
- La limpieza directa no suma puntos en la implementación actual.

### Fin y reinicio

- El HUD muestra la puntuación durante la partida.
- El Game Over muestra la puntuación final e indica que se pulse espacio.
- `GameManager` reinicia la escena y deja la puntuación a cero.
- Estado pendiente de corregir: los asteroides que ya estaban en pantalla siguen procesándose tras finalizar; está descrito en [ISSUES.md](ISSUES.md).

## 6. Interfaz y lectura visual

| Elemento | Función |
|---|---|
| Fondo espacial | Sitúa la acción y separa los sprites del fondo |
| Nave y láser | Identifican con claridad al jugador y su ataque |
| Variantes de roca | Comunican tamaño y valor de puntuación |
| HUD | Mantiene visible la puntuación |
| Panel de Game Over | Confirma el final, muestra el resultado y explica el reinicio |

La dirección actual usa sprites 2D, fondo oscuro, acento naranja y tipografía de estilo arcade. La versión actual no tiene música, efectos de sonido, menú de inicio, pausa ni opciones de accesibilidad configurables.

## 7. Alcance por fases

### MVP — prototipo actual

- [x] Movimiento, disparo y colisiones básicas.
- [x] Tres tamaños de asteroide y puntuación.
- [x] Potenciador de limpieza.
- [x] HUD, Game Over y reinicio.
- [ ] Cerrar las incidencias de estado final y velocidad diagonal del [backlog](ISSUES.md).
- [ ] Verificar procedencia y licencia de todos los recursos.

### Fase 1 — pulido y estabilidad

- [ ] Un único estado de partida que detenga spawners, movimiento y colisiones al finalizar.
- [ ] Velocidad consistente en movimiento cardinal y diagonal.
- [ ] Feedback de daño, recogida y puntuación con animación y sonido.
- [ ] Pausa, menú inicial y opción de volver a jugar.
- [ ] Prueba manual documentada para comienzo, colisiones, puntuación, potenciador, fin y reinicio.

### Fase 2 — contenido y rejugabilidad

- [ ] Dificultad progresiva con ritmo y patrones de aparición ajustables.
- [ ] Récord local persistente y pantalla de resultados.
- [ ] Efectos de sonido, música y controles de volumen.
- [ ] Configuración de controles y opciones visuales básicas.
- [ ] Exportaciones de escritorio con instrucciones de publicación.

Las fases 1 y 2 son propuestas de diseño, no compromisos de entrega.

## 8. Requisitos de calidad

- Ejecutar en Godot 4.8 estable con la escena principal configurada en `project.godot`.
- Mantener cada entidad jugable en una escena reutilizable y evitar dependencias ocultas entre rutas de nodos.
- No crear nuevos objetos cuando la partida ya está finalizada.
- Mostrar una puntuación final estable y reiniciar desde un estado limpio.
- Mantener movimiento controlable y equilibrado en las ocho direcciones.
- Registrar fuente, autoría y licencia de cada recurso no original antes de distribuir el juego.

## 9. Criterio de aceptación de una partida

Una partida se considera coherente cuando inicia desde la escena principal, permite mover y disparar, aplica correctamente puntuación y potenciador, finaliza por colisión o por límite, muestra un resultado estable y permite reiniciar sin objetos ni puntuación heredados.
