# FavoriteAthletes (MVC)

## Estructura MVC

El patrón MVC (Modelo-Vista-Controlador) es una forma de organizar el código en tres capas principales con el objetivo de separar responsabilidades, facilitar el mantenimiento y mejorar la escalabilidad de la aplicación. El **Modelo** se encarga de la lógica de negocio y datos, la **Vista** es la interfaz que el usuario ve y con la que interactúa, y el **Controlador** actúa como intermediario que coordina la comunicación entre modelo y vista.

En este proyecto:
- **Modelo:** `Athlete.swift` define la estructura y propiedades de un atleta.
- **Vista:** Las vistas construidas con SwiftUI, como `AthletesListView`, `AthleteDetailView` y los componentes de lista y formulario, son las encargadas de mostrar la información y captar la interacción del usuario.
- **Controlador:** `AthletesStore` funciona como la capa de lógica y orquestación. Aunque en SwiftUI no existe un ViewController clásico, la responsabilidad del controlador recae en este store observable que maneja la lógica de negocio, los datos y la coordinación.

No es buena práctica poner toda la lógica en un ViewController o directamente en una Vista porque esto genera un alto acoplamiento entre la lógica y la interfaz, dificultando las pruebas unitarias, la reutilización del código y viola el Principio de Responsabilidad Única (SRP), haciendo el código más complejo y difícil de mantener.

La responsabilidad del controlador es coordinar el flujo de datos, validar la información y actualizar el modelo según las acciones del usuario. NO debe encargarse de renderizar la interfaz gráfica, contener estado exclusivo de presentación ni interactuar de forma rígida y directa con las vistas.

## Cómo usar

1. Abrir la aplicación.
2. Verás la lista de atletas disponibles.
3. Presiona el botón "+" para agregar un nuevo atleta.
4. Toca un atleta en la lista para editar su información.
5. Desliza un atleta hacia la izquierda para eliminarlo.
6. Usa el botón "Editar" para reordenar la lista de atletas.

## Checklist

- Código en GitHub: este proyecto.
- Capturas: agregar al entregar. Para tomar screenshots en iOS, usa el atajo (`Cmd + Shift + 4` en macOS para seleccionar área) o el simulador con `Cmd + S`.
- Cuestionario: respondido arriba.
