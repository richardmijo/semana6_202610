# Guía de Ingeniería y Prompts con IA para Proyectos Flutter

> **Idea central:** Usar IA no está prohibido, pero en programación móvil profesional **tú eres el arquitecto y la IA es tu asistente**. Si no conoces los términos técnicos correctos, la IA te entregará código con colores quemados, overflows en tablet y navegación rota.

---

## 1. Tema, Roles de Color, Modo Oscuro y Contraste

| ❌ Prompt Novato (qué NO pedir) | ✅ Prompt de Ingeniero (qué SÍ pedir) |
| :--- | :--- |
| *"Hazme una app de cine bonita en modo oscuro con botones rojos."* | *"Crea `lib/core/theme/app_theme.dart` con Material 3 (`useMaterial3: true`), `ThemeData` claro y oscuro usando `ColorScheme.fromSeed(seedColor: ...)`. Todos los widgets deben usar roles semánticos (`surface`, `surfaceContainerLow`, `onSurface`, `primary`, `onPrimary`, `error`, `onError`). Prohibido usar `Colors.black`, `Colors.white` o hexadecimales quemados para fondos o textos."* |

### Señales de alerta al auditar código generado por IA
- [ ] ¿Aparece `Colors.black`, `Colors.white` o `Colors.grey[900]` en textos o tarjetas? → **Pídele refactorizar a `Theme.of(context).colorScheme`.**
- [ ] Al cambiar entre modo claro y modo oscuro, ¿algún texto se vuelve ilegible? → **Usa siempre el par correspondiente (`primary` + `onPrimary`, `surface` + `onSurface`, `errorContainer` + `onErrorContainer`).**

---

## 2. Diseño Adaptable (`MediaQuery`, `LayoutBuilder` y Clases de Tamaño)

| ❌ Prompt Novato | ✅ Prompt de Ingeniero |
| :--- | :--- |
| *"Haz esta pantalla responsive para que se vea bien en todos los celulares."* | *"Implementa clases de tamaño de Material 3 (`compact < 600`, `medium 600-839`, `expanded >= 840`) usando `MediaQuery.sizeOf(context).width` para cambiar el shell entre `NavigationBar` (compact) y `NavigationRail` (medium/expanded). Para grids y tarjetas internas usa `LayoutBuilder` basado en `constraints.maxWidth`, sin anchos fijos que causen `RenderFlex overflow`."* |

### Regla rápida para recordar cuándo usar cada uno
- **`MediaQuery.sizeOf(context)`** → mide **toda la ventana/pantalla** (ideal para el layout global: `NavigationBar` vs `NavigationRail`, vista simple vs vista dividida).
- **`LayoutBuilder`** → mide **el espacio disponible que le asignó el widget padre** (ideal para calcular columnas de un `GridView` o adaptar un componente reutilizable).

### Señales de alerta al auditar código generado por IA
- [ ] ¿Usó `width: 350` o `height: 600` fijos en lugar de `Expanded`, `Flexible`, `ConstrainedBox` o `LayoutBuilder`? → **Al girar el teléfono o abrir en tablet saldrá la franja amarilla/negra de overflow.**
- [ ] ¿Usó `MediaQuery.of(context).size` dentro de un `GridView` en vez de `LayoutBuilder`? → **Si hay un `NavigationRail` al lado, el cálculo quedará descuadrado.**

---

## 3. Navegación Básica (`Navigator`) vs. `go_router`

| ❌ Prompt Novato | ✅ Prompt de Ingeniero |
| :--- | :--- |
| *"Conecta las pantallas de login, inicio y detalle."* | *"Configura navegación declarativa centralizada en `lib/core/router/app_router.dart` usando `go_router` y `MaterialApp.router`. Usa `StatefulShellRoute.indexedStack` para las pestañas principales manteniendo su estado, rutas dinámicas con `pathParameters` (`/movie/:id`), `redirect` para proteger rutas privadas (`/profile`) y `errorBuilder` para una pantalla 404. Usa `context.go` para flujos de reemplazo (login/logout) y `context.push` para vistas apiladas que devuelven resultado."* |

### Señales de alerta al auditar código generado por IA
- [ ] ¿Usó `Navigator.push` para pasar de `Login` → `Home`? → **Bug clásico:** el usuario puede presionar "Atrás" y regresar al Login. Debe ser `pushReplacement` (en `Navigator`) o `context.go('/feed')` (en `go_router`).
- [ ] ¿Las rutas están regadas como strings duplicados sin `errorBuilder`? → **Pide centralizarlas en `app_router.dart` y manejar IDs inexistentes.**
- [ ] ¿Al cambiar de pestaña en el menú inferior se pierde la posición del scroll? → **Pide usar `StatefulShellRoute.indexedStack`.**

---

## 4. Checklist de Entrega para tu Proyecto de Fin de Semestre

Antes de dar por terminada cualquier pantalla (hecha a mano o asistida con IA), verifica estos **5 puntos**:

1. **Tema y Contraste:** Activa Modo Claro y Modo Oscuro → todo texto y botón sigue siendo 100% legible.
2. **Sin Overflows:** Gira el emulador/celular a horizontal → cero advertencias amarillas/negras de `RenderFlex overflow`.
3. **Adaptabilidad real:** El layout aprovecha el espacio en horizontal/tablet (`NavigationRail`, más columnas con `LayoutBuilder`, o `ConstrainedBox(maxWidth: ...)`).
4. **Pila de navegación limpia:** Desde el Home, presionar "Atrás" NO regresa al Login; cerrar sesión limpia el acceso a pantallas privadas.
5. **Rutas robustas:** Abrir un enlace con ID válido funciona (`/item/:id`) y un ID o ruta inválida muestra una pantalla de error amigable en lugar de crashear.
