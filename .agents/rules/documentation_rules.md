# Reglas de documentación

- Documentar comportamiento comprobado y citar archivos del repositorio en rutas relativas.
- Separar claramente implementado, placeholder, anunciado y pendiente. README actual anuncia capacidades que no aparecen en el código.
- Mantener `AGENTS.md` como índice conciso; los detalles van en reglas, skills, workflows y `docs/`.
- Registrar decisiones arquitectónicas relevantes como ADR con estado, contexto, decisión, consecuencias y fecha solo cuando la fecha sea conocida.
- Incluir versiones exactas únicamente si están en lock/configuración o se observaron directamente, diciendo de dónde provienen.
- No incluir secretos, rutas personales, logs íntegros ni contenido sensible. Corregir encoding solo dentro del alcance de la tarea.
- Revisar enlaces relativos y nombres de archivos antes de finalizar. No documentar cambios pendientes como completados.
