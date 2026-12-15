# 🤝 Guía de contribución

Gracias por ayudar a mejorar Asteroids Shooter. Los cambios deben mantener el juego sencillo de ejecutar y actualizar la documentación cuando modifiquen sus reglas.

## Flujo de trabajo

1. Consulta `docs/ISSUES.md` y elige una incidencia o describe el cambio que propones.
2. Crea una rama corta a partir de `main`, por ejemplo `fix/diagonal-speed` o `docs/update-gdd`.
3. Haz un cambio acotado y conserva las escenas y recursos existentes salvo que el cambio los necesite.
4. Abre un pull request que explique el problema, la solución y cómo revisarla.
5. Solicita revisión a otra persona antes de integrar el cambio.

## Antes de solicitar revisión

- Abre el proyecto con Godot 4.8 estable y confirma que la escena principal se puede ejecutar.
- Recorre manualmente el flujo que toca el cambio: movimiento, disparo, puntuación, potenciador, Game Over o reinicio, según corresponda.
- Comprueba la salida del depurador y evita errores o advertencias nuevas.
- Actualiza `README.md`, `docs/GDD.md` o `docs/ARCHITECTURE.md` si cambian controles, reglas o estructura.
- Añade atribución y licencia si incorporas recursos externos.

## Estilo del proyecto

- Usa nombres descriptivos y consistentes para escenas, scripts, grupos y acciones del Input Map.
- Mantén cada escena responsable de una entidad o función clara.
- Evita duplicar el estado global de puntuación o de partida.
- Describe los defectos con pasos reproducibles y criterios de aceptación observables.

## Plantillas

Al abrir una incidencia en GitHub, utiliza las plantillas de informe de error o propuesta de mejora disponibles en `.github/ISSUE_TEMPLATE/`.
