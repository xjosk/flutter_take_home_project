# StudyBot

StudyBot, ¡asistente virtual sobre ciencia!

![robot](./assets/graphics/images/robot.png)

## Configuración

¿Cómo puedo correr este proyecto?

- Descargar archivo y descomprimir **firebase.zip** adjunto en el correo
- Copiar/mover archivo **google-services.json** a la siguiente dirección: **android/app/[aquí va]**
    - ![android](./assets/readme/android_firebase.png)
- Copiar/mover archivo **GoogleService-Info.plist** a la siguiente dirección: **ios/Runner/[aquí va]**
    - ![ios](./assets/readme/ios_firebase.png)
- Copiar/mover archivo **firebase_options.dart** a la siguiente dirección **lib/[aquí va]**
    - ![flutter](./assets/readme/flutter_firebase.png)
- Copiar y pegar archivo **.env.example**, posteriormente, renombrar a **.env.dev**
    - ![env](./assets/readme/env.png)
- De último, correr la task **buildEnvDev** o correr el proyecto, ambas generan el archivo **environment_config.dart** con las URL's necesarias

## ¿Qué hace la aplicación?

### Autenticación con Pipedream

Cuenta con autenticación opcionalmente persistente mediante el uso del paquete de **flutter_secure_storage**, las credenciales correctas son:

- Usuario: **admin**
- Password: **password**

Pero por favor... ¡siéntete con la libertad de poner de manera errónea las credenciales también!

![alt text](./assets/readme/login.png)

### Chat en vivo con ¡StudyBot! 🤖

¡Envíale un saludo a **StudyBot**! Pregúntale todas tus dudas que tengas sobre ciencia, hace lo mejor para no salirse del tópico 😅.

Utiliza el modelo generativo en vivo de **gemini-2.0-flash-live-001** para una experiencia más fluida, lastimosamente este modelo no permite generación o recepción de imágenes.

![alt text](./assets/readme/chat.png)

## ¡Envíale una imagen para que la analice!

Sí tuviera los tokens suficientes para hacerlo... otro impedimento del **free tier** de Google AI es que no encontré la manera de generar o recibir imágenes de forma gratuita con el modelo de **gemini-2.5-flash-image**, de todas formas, ¡hice el esfuerzo de hacer un selector de imágenes funcional, por favor, siéntete libre de usarlo!

![alt text](./assets/readme/chat_attach.png)

![alt text](./assets/readme/chat_attach_1.png)

También cuenta con **persistencia del chat**, incluyendo las imágenes y el texto, puedes reiniciar la app y la conversación pasada seguirá guardada en la memoria del celular.

Si la sesión llegara a terminar o perderse, ¡el modelo generativo en vivo nos notifica!

![alt text](./assets/readme/chat_finished.png)

## Pokemon API

Cuenta con una sección que incluye la implementación de la **API de Pokemon**, la cual cuenta con:

- [x] Carga perezosa
- [x] Paginación (solo debes llegar hasta el final del desplazamiento y cargará más)

![alt text](./assets/readme/pokemon.png)

## Actualización

La última iteración de la app tiene botones de navegación destacables.

![alt text](./assets/readme/navbar.png)

# ¡Muchas gracias!

Muchas gracias por haber llegado hasta aquí, espero sea de su agrado la aplicación, como también fue de mi agrado hacerla, tuve mucha atención al detalle al manejo de errores, ¡espero ustedes también lo noten, un saludo!