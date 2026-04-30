# Estructura recomendada del repositorio

## Árbol de directorios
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

## Adaptación usada en esta plantilla
Para mantener compatibilidad con flujos comunes de GitHub Classroom, aquí se usa:
- `README.md`
- `docs/`
- `scripts/`
- `tests/`
- `src/`

## Explicación de carpetas
- `docs/`: documentación principal de la propuesta.
- `src/`: código fuente mínimo del prototipo.
- `scripts/`: scripts de ejecución y apoyo.
- `tests/`: checklist y plan breve de pruebas.

## Explicación de archivos
- `README.md`: guía general de la actividad.
- `docs/propuesta.md`: plantilla de diseño de la propuesta.
- `docs/caso_de_uso.md`: descripción del flujo de uso.
- `docs/estructura_repositorio.md`: convención de organización.
- `docs/plan_de_pruebas.md`: plantilla de pruebas.
- `scripts/run.sh`: ejecución mínima adaptable por lenguaje.
- `tests/test_plan.md`: checklist compacto de validación.
- `src/main.py`: ejemplo base de prototipo.

## Reglas para nombrar archivos
- Usar minúsculas.
- Separar palabras con guion bajo (`_`) cuando aplique.
- Evitar espacios y acentos en nombres técnicos.
- Mantener nombres cortos y descriptivos.

## Reglas para evitar desorden
- No crear carpetas extra sin justificación.
- No mezclar documentación con código fuente.
- Evitar archivos duplicados.
- Cada archivo debe tener propósito claro.

## Nota de tamaño del proyecto
Mantén **pocos archivos** y **funciones pequeñas**. Prioriza claridad, no volumen de código.
