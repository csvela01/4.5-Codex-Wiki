# Estructura del Repositorio

## Árbol recomendado
```text
nombre-del-proyecto/
├── LÉAME.md
├── documentos/
│ ├── propuesta.md
│ ├── caso_de_uso.md
│ ├── estructura_repositorio.md
│ └── plan_de_pruebas.md
├── src/
│ └── principal.<ext>
├── guiones/
│ └── run.sh
└── pruebas/
    └── test_plan.md
```

## Explicación de carpetas
- `documentos/`: contiene planeación, propuesta, caso de uso y pruebas.
- `src/`: código fuente mínimo del prototipo.
- `guiones/`: scripts de apoyo para ejecución local.
- `pruebas/`: evidencia y checklist de validación.

## Explicación de archivos
- `LÉAME.md`: guía general de la actividad.
- `propuesta.md`: definición técnica y alcance.
- `caso_de_uso.md`: interacción del usuario paso a paso.
- `estructura_repositorio.md`: reglas de orden del proyecto.
- `plan_de_pruebas.md`: casos de prueba documentados.
- `principal.<ext>`: punto de entrada del prototipo.
- `run.sh`: ejecución básica para revisión rápida.
- `test_plan.md`: checklist final de verificación.

## Reglas para nombrar archivos
- Usa minúsculas y guion bajo para documentos (`caso_de_uso.md`).
- Usa nombres explícitos y cortos.
- Evita nombres ambiguos como `nuevo.md` o `final2.py`.

## Reglas para evitar desorden
1. No dupliques documentos con versiones innecesarias.
2. Mantén una sola fuente de verdad para cada tema.
3. Mueve borradores fuera de la rama final antes de entregar.
4. Si agregas archivos, justifica su propósito en el README.

## Nota de tamaño del proyecto
Mantén pocos archivos y funciones pequeñas. La meta es calidad de diseño y documentación, no volumen de código.
