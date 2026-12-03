# Prompt de Auditoría Técnica con IA (Flutter)

Usa esta guía en **tu proyecto de fin de semestre** (y para la **GTA S6**) para auditar tu código como un revisor profesional antes de entregar.

> **Regla de oro:** La IA aquí actúa como **auditor (solo lectura)**. Primero identifica los defectos reales con archivo y línea, **verifícalos tú en tu teléfono/emulador** y luego corrígelos con criterio en un commit separado.

---

## Paso 1 — Radiografía automática en terminal (evidencia exacta)

Antes de preguntar a la IA, corre estos dos comandos en la raíz de tu proyecto Flutter:

### 1. Análisis estático oficial
```bash
dart analyze
```

### 2. Búsqueda rápida de antipatrones comunes
**En macOS / Linux / Git Bash:**
```bash
grep -rnE "Color\(0x|Colors\.|withOpacity|surfaceVariant|textScaleFactor|primarySwatch|fontSize:|MediaQuery\.of\(|Navigator\.push\(" lib/
```

**En Windows (PowerShell):**
```powershell
Select-String -Path lib\**\*.dart -Pattern "Color\(0x|Colors\.|withOpacity|surfaceVariant|textScaleFactor|primarySwatch|fontSize:|MediaQuery\.of\(|Navigator\.push\("
```

> **Ojo:** No toda coincidencia es automáticamente un error (por ejemplo, un degradado oscuro sobre una fotografía sí puede usar `Colors.black`). Tu trabajo como desarrollador es distinguir **defectos reales** de casos válidos.

---

## Paso 2 — Prompt Auditor Senior (copiar y pegar)

Pega este prompt en tu asistente de IA dentro de tu proyecto (puedes adjuntar también la salida del Paso 1):

```text
Actúa como un Senior Flutter Code Reviewer y audita mi proyecto COMPLETO.
REGLA ESTRICTA: NO modifiques ningún archivo todavía. Solo analiza y entrega un reporte técnico.

Evalúa exactamente estos 5 ejes y cita archivo + número de línea en cada hallazgo:

1. TEMA, CONTRASTE Y ACCESIBILIDAD (Material 3):
   - Colores quemados (`Color(0x...)`, `Colors.white`, `Colors.black`, etc.) en lugar de `Theme.of(context).colorScheme`.
   - Textos o íconos que NO usan el par `on*` correspondiente a su fondo (`primary`/`onPrimary`, `surface`/`onSurface`).
   - Estilos con `fontSize:` escrito a mano en lugar de `Theme.of(context).textTheme`.
   - APIs obsoletas: `withOpacity`, `background`, `surfaceVariant`, `textScaleFactor`, `primarySwatch`.
   - Falta de `darkTheme` o elementos que quedan ilegibles en modo oscuro o con texto del sistema al 200%.

2. DISEÑO ADAPTABLE:
   - Anchos/altos fijos (`width: 350`, `height: 600`) o `Row`/`Column` propensos a `RenderFlex overflow` al girar el teléfono o en tablet.
   - Uso de `MediaQuery.of(context).size` en vez de `MediaQuery.sizeOf(context)` o falta de `LayoutBuilder` en grids/paneles.
   - Pantallas que ignoran `SafeArea`.

3. NAVEGACIÓN (`go_router` y rutas en archivos):
   - Rutas escritas como strings sueltos en varios archivos en lugar de constantes centralizadas (`app_routes.dart` / `app_router.dart`).
   - Mal uso de `push` vs `go` (ej. usar `push` en Login/Logout dejando pantallas atrás en la pila).
   - Falta de `errorBuilder` (404), manejo de IDs inexistentes en `/recurso/:id`, o rutas privadas sin `redirect`.

4. ESTADO CON `Provider`:
   - Uso incorrecto de `context.watch` dentro de callbacks (`onPressed`, `onTap`, `initState`) en vez de `context.read`.
   - Estado compartido que se está pasando manualmente por 3+ constructores (prop drilling) en lugar de vivir en un `ChangeNotifier`.
   - Lógica de negocio o llamadas pesadas metidas dentro del método `build()`.

5. ARQUITECTURA LIMPIA Y MANTENIBILIDAD:
   - Separación clara por carpetas (`core/`, `data/`, `features/` o capas equivalentes: UI separada de modelos, providers y servicios).
   - Widgets gigantes (>250 líneas) que mezclan UI, lógica y datos quemados en un solo archivo.

Formato obligatorio de salida:
1) Tabla de hallazgos con 5 columnas: [Eje | Severidad (Alta/Media/Baja) | Archivo y Línea | Qué está mal y por qué | Cómo corregirlo paso a paso (sin reescribir el archivo entero)].
2) Separa explícitamente DEFECTOS reales (incumplen un criterio técnico medible) de PREFERENCIAS de estilo.
3) Al final, dame un plan de corrección en 3 commits pequeños y ordenados.
```

---

## Paso 3 — Pruebas obligatorias en tu teléfono antes de hacer el commit final

Verifica en tu dispositivo físico o emulador estas **4 condiciones**:
- [ ] **Modo claro (vertical):** contraste legible (≥ 4.5:1) y tipografía desde `TextTheme`.
- [ ] **Modo oscuro (vertical):** sin tarjetas blancas ni textos oscuros perdidos.
- [ ] **Horizontal / Tablet:** sin `RenderFlex overflow`, aprovechando el espacio con `MediaQuery.sizeOf` / `LayoutBuilder`.
- [ ] **Letra del sistema al máximo (200%):** sin textos cortados ni botones rotos, respetando `SafeArea`.

### Flujo recomendado de commits
1. `git commit -m "Código original generado por IA"` *(antes de corregir)*
2. `git commit -m "Correcciones de la auditoría"` *(después de aplicar y verificar en el teléfono)*
