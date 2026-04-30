# Plantilla de caso de uso

## 1) Usuario principal
¿Quién usará el sistema?

## 2) Contexto del usuario
¿En qué situación lo usa y con qué objetivo?

## 3) Situación inicial
Estado antes de ejecutar el programa.

## 4) Flujo principal (paso a paso)
1.
2.
3.
4.

## 5) Flujo alternativo
Describe una ruta alterna válida.

## 6) Errores posibles
- Error 1:
- Error 2:
- Error 3:

## 7) Resultado esperado
¿Qué debe ocurrir si todo sale bien?

## 8) Ejemplo de uso en terminal
```bash
# Ejemplo genérico
bash scripts/run.sh
```

## 9) ¿Por qué este caso de uso es pequeño y viable?
Explica por qué se puede completar en poco tiempo y sin dependencias complejas.

---

# Interpretación del diagrama del sistema con Raspberry Pi Pico y keypad

El diagrama corresponde a un sistema basado en **Raspberry Pi Pico** que integra un keypad 4x4 y 12 LEDs como salidas visuales.

Dado que algunas herramientas no interpretan diagramas visuales de forma directa, esta descripción textual permite documentar el circuito y facilitar su implementación.

## Descripción del hardware
- **Microcontrolador:** Raspberry Pi Pico.
- **Teclado matricial 4x4:** entrada principal.
- **12 LEDs:** 8 azules y 4 rojos.
- **Resistencias de 220Ω:** en serie con cada LED.
- **Resistencias de 1kΩ:** originalmente usadas como pull-up en filas (opcionales si se usan pull-ups internos).

## Conexión del keypad
- Columnas:
  - C1 → GP19
  - C2 → GP18
  - C3 → GP17
  - C4 → GP16
- Filas:
  - R1 → GP26
  - R2 → GP22
  - R3 → GP21
  - R4 → GP20

## Conexión de LEDs
- LEDs 1–8: GP4–GP11.
- LEDs A–D: GP2, GP3, GP27 y GP28.
- Todos los cátodos a GND, con resistencia en serie por LED.

## Funcionamiento general
1. Se escanea el keypad por columnas.
2. Se detecta la tecla por lectura de filas.
3. Cada tecla activa una acción sobre LEDs (toggle, encendido total o apagado total por grupos).

## Conclusión
La traducción del diagrama a especificación textual ayuda a convertir hardware en requisitos implementables y documentables para prácticas pequeñas en sistemas embebidos.
