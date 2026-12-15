# 🐛 Incidencias de funcionamiento

Este backlog priorizado se ha preparado revisando el código de la versión actual. Cada ficha incluye contexto, pasos para reproducir el problema y criterios de aceptación; puede trasladarse directamente al tracker del repositorio.

Repositorio: [INFANTA-PMDM-2627/asteroids-shooter](https://github.com/INFANTA-PMDM-2627/asteroids-shooter/issues)

## 1. El spawner crea un asteroide adicional después del Game Over

**Tipo:** error · **Prioridad sugerida:** P2 · **Área:** spawner / estado de partida

### Descripción

En `scenes/spawners/asteroid_spawner.gd`, `create_asteroid()` detiene el temporizador si `GameManager.is_game_over` es verdadero, pero no sale de la función. A continuación selecciona e instancia un asteroide.

### Pasos para reproducir

1. Iniciar una partida y esperar a que un asteroide alcance el límite izquierdo.
2. Dejar que llegue el siguiente pulso del temporizador.
3. Observar que se crea un asteroide cuando el Game Over ya está activo.

### Resultado esperado

No se instancia ningún asteroide si la partida ha terminado.

### Criterios de aceptación

- La función termina antes de elegir o instanciar una escena si `is_game_over` es verdadero.
- No quedan nodos nuevos ni aparecen errores en la consola.
- Se comprueba el caso en que el Game Over ocurre justo antes de un pulso del temporizador.

## 2. Congelar la simulación al terminar la partida

**Tipo:** error · **Prioridad sugerida:** P1 · **Área:** ciclo de vida / estado de partida

### Descripción

Al producirse el Game Over se bloquea el control del jugador y los spawners detienen sus temporizadores, pero los asteroides que ya existen siguen ejecutando `_process()` y desplazándose. El panel final aparece mientras el campo continúa cambiando.

### Pasos para reproducir

1. Esperar a que haya varios asteroides en pantalla.
2. Provocar el Game Over mediante una colisión o dejando que una roca alcance el borde izquierdo.
3. Observar los asteroides restantes mientras se muestra el panel final.

### Resultado esperado

La simulación se detiene, la puntuación final queda estable y el reinicio inicia una escena limpia.

### Criterios de aceptación

- Los objetos de juego no avanzan ni generan nuevas colisiones después del Game Over.
- La puntuación mostrada no cambia mientras está visible el panel final.
- `Espacio` reinicia la partida con puntuación cero y sin entidades heredadas.

## 3. Normalizar el movimiento diagonal de la nave

**Tipo:** error · **Prioridad sugerida:** P2 · **Área:** controles / equilibrio

### Descripción

En `scenes/player/player.gd`, los ejes se multiplican directamente por `speed`. Al combinar dos direcciones, la magnitud es `speed × √2`, aproximadamente un 41 % superior a la velocidad cardinal.

### Pasos para reproducir

1. Mantener una dirección cardinal durante un intervalo.
2. Repetir el intervalo manteniendo una dirección diagonal.
3. Comparar la distancia recorrida.

### Resultado esperado

La velocidad máxima es equivalente en movimiento cardinal y diagonal.

### Criterios de aceptación

- El vector de movimiento se limita a longitud 1 antes de aplicar la velocidad.
- La velocidad cardinal configurada no cambia.
- El control se detiene correctamente al soltar las teclas.

## Orden recomendado

1. Congelar la simulación al terminar: estabiliza el ciclo de vida y la puntuación final.
2. Evitar la instancia adicional: cierra el caso límite del spawner.
3. Normalizar la velocidad diagonal: corrige el equilibrio de movimiento.
