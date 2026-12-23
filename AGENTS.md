# AGENTS.md · Sitio de curso

Instrucciones para cualquier asistente (Claude Code u otro) que trabaje en este repositorio.
La primera parte es **común a todos los cursos** y viene de la plantilla `paulo-garrido/plantilla-curso`.
La última sección es **propia de este curso**.

---

## 1. Contexto

- Docente: Paulo Garrido.
- Programa: Maestría en Formulación y Evaluación de Proyectos · Escuela de Estudios de Postgrado · Facultad de Ciencias Económicas · USAC.
- El sitio se publica en GitHub Pages desde la carpeta `docs/`.
- Página que reúne todos los cursos: <https://paulo-garrido.github.io/> (repositorio `paulo-garrido.github.io`).
- Idioma de todo el contenido: español.
- Análisis de datos y ejemplos de código: **R**.

## 2. Estructura del repositorio

```
_quarto.yml            menú, pie y opciones del sitio
_variables.yml         datos del curso (nombre, código, ciclo…)
_brand.yml             color de acento del curso
_extensions/paulo-garrido/curso/   ESTILO COMÚN — no editar aquí (ver §3)
assets/curso.scss      ajustes de estilo propios de este curso
assets/img/            logos, foto del docente, foto del campus
index.qmd              portada
programa.qmd           programa del curso (+ programa/programa.pdf)
sesiones/sesionNN.qmd  una página por sesión
presentaciones/sesionNN/index.qmd   diapositivas de la sesión (RevealJS)
casos/casoNN.qmd       estudios de caso (+ documentos y datos)
tareas/tareaNN.qmd     instrucciones y rúbrica de cada tarea
lecturas/              bibliografía y PDF
evaluaciones/rubricas/ rúbricas para calificar (no se publica)
docs/                  sitio renderizado (no editar a mano)
```

## 3. Identidad visual (común)

- El estilo vive en `_extensions/paulo-garrido/curso/` y se actualiza con `quarto update paulo-garrido/plantilla-curso`.
  **Nunca** editar esos archivos dentro de un curso: los cambios se perderían en la próxima actualización.
  Si algo del estilo común debe cambiar, se cambia en el repositorio de la plantilla.
- Lo único que cambia entre cursos es el **acento** (`_brand.yml`). Base: azul `#0b2e4f`.
- Ajustes propios de un curso: `assets/curso.scss`.
- Páginas web: `format: curso-html` (ya definido en `_quarto.yml`).
- Diapositivas: `format: curso-revealjs`.
- Clases disponibles en páginas: `.course-hero`, `.resource-grid`/`.resource-card`, `.aviso`, `.ficha-recursos`, `.tags`/`.tag`, `.course-btn .primary|.secondary|.outline`.
- Clases disponibles en diapositivas: `.idea`, `.definicion`, `.ecuacion`, `.aplicacion`, `.big`, `.nota`, `.fuente`, `.acento`. Un encabezado `# Título` crea una diapositiva de sección con fondo azul.
- No usar CSS en línea ni estilos sueltos dentro de los `.qmd` si existe una clase para ello.

## 4. Convenciones

- Nombres de archivo en minúsculas, sin tildes ni espacios, con dos dígitos: `sesion03.qmd`, `caso02.qmd`, `tarea01.qmd`.
- Cada sesión, estudio de caso y tarea lleva en su encabezado `title`, `description`, `date` y `order`: los listados se construyen solos a partir de ellos.
- Datos del curso: usar `{{< var curso.nombre >}}` etc. en lugar de escribirlos a mano.
- Ecuaciones en LaTeX (`$...$`, `$$...$$`).
- Código R con chunks `{r}` y `#| label:`. El sitio usa `freeze: auto`: confirmar con el docente antes de borrar `_freeze/`.

## 5. Antes de publicar

1. Revisar las sesiones anteriores y conservar diseño y estructura.
2. Ejecutar `quarto render` sin errores (incluidas las diapositivas RevealJS).
3. Revisar en `quarto preview` la navegación, los enlaces y que existan los recursos (PDF, xlsx, datos).
4. Reportar la lista de archivos modificados.
5. **Nunca** hacer `push` sin haber comprobado el render.

## 6. Privacidad

- **Nunca** publicar información individual de estudiantes (notas, nombres en listas de calificación, correos, entregas).
- `evaluaciones/` y cualquier archivo con datos de estudiantes quedan fuera de `docs/` y en `.gitignore` si contienen datos personales.

## 7. Calificación

- Calificar **exclusivamente** con la rúbrica correspondiente en `evaluaciones/rubricas/`.
- No penalizar aspectos que la rúbrica no contempla.
- Nunca modificar una nota sin indicar: estudiante, actividad, criterio, puntuación y justificación.
- El resultado incluye: nota por criterio, nota total, comentario breve y aspectos a mejorar.
- No modificar la estructura de evaluación sin autorización del docente.

---

## 8. Propio de este curso

- Curso: Gestión del Riesgo e Impacto Ambiental de Proyectos · 304 FP · 2027-I
- Repositorio: `paulo-garrido/riesgo-ambiental-304fp`
- Acento: `#d97706` (ámbar)
- Secciones: programa, sesiones, presentaciones, lecturas, tareas y estudios de caso. Este curso **no lleva laboratorios**: los estudios de caso (`casos/`) ocupan su lugar en el menú, la portada y el programa.
- Contenido pendiente: todo lo que falta está marcado con `Por definir` (`grep -rn "Por definir" --include=*.qmd --include=*.yml .`). No inventar fechas, temas, ponderaciones ni bibliografía: los da el docente.
- `sesion01`, `caso01` y `tarea01` son modelos: completarlos y copiarlos para crear los siguientes. Al conocer la fecha, agregar `date: AAAA-MM-DD` al encabezado.
- Particularidades (software adicional, formato de entregas, etc.): Por definir.
