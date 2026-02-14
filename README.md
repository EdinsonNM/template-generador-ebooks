# Plantilla para Generación de Libros (Markdown a EPUB/PDF)

Esta carpeta `template` proporciona una estructura base para escribir y generar libros electrónicos y documentos en formato EPUB (y PDF) a partir de archivos Markdown, utilizando Pandoc como motor de generación.

El propósito de esta plantilla es facilitar la creación de contenido enfocado en la escritura, mientras que la estructura y los scripts se encargan de la compilación y el formato.

## 📂 Estructura del Template

- **`frontmatter/`**: Archivos introductorios (portada, prólogo, dedicatorias, etc.).
- **`storyline/`**: El contenido principal de tu libro, organizado por capítulos o secciones.
- **`assets/`**: Imágenes y recursos estáticos.
- **`metadata.yaml`**: Archivo de configuración principal (título, autor, idioma, etc.).
- **`styles.css`**: Hoja de estilos para personalizar la apariencia del EPUB.
- **`build.ps1` / `build.sh`**: Scripts de automatización para compilar el libro.

## 🚀 Cómo Usar esta Plantilla

1.  **Iniciar un Nuevo Proyecto**:
    Copia el contenido de esta carpeta `template` a un nuevo directorio o úsala como base para tu repositorio.

2.  **Configurar Metadatos**:
    Edita el archivo `metadata.yaml` para definir los detalles de tu obra:
    -   `title`: Título del libro.
    -   `author`: Nombre del autor.
    -   `identifier`: Identificador único (UUID/ISBN).
    -   `cover-image`: Ruta a la imagen de portada.

3.  **Escribir Contenido**:
    -   Crea y edita archivos Markdown (`.md`) en las carpetas `frontmatter/` y `storyline/`.
    -   El orden alfabético de los archivos determina el orden de las secciones en el libro final. Se recomienda usar prefijos numéricos (ej: `01-intro.md`, `02-capitulo1.md`).

4.  **Compilar (Build)**:
    Utiliza los scripts incluidos para generar el archivo final en la carpeta `dist/`.

    -   **Windows:** Ejecuta `./build.ps1` en PowerShell.
    -   **Linux / macOS:** Ejecuta `./build.sh` en la terminal (requiere permisos de ejecución: `chmod +x build.sh`).

## 🛠️ Requisitos

-   **Pandoc**: Motor de conversión de documentos universal.
    -   **Windows**: `winget install pandoc` o descargar el instalador .msi desde [GitHub](https://github.com/jgm/pandoc/releases/latest).
    -   **macOS**: `brew install pandoc` (usando Homebrew) o descargar el paquete desde [GitHub](https://github.com/jgm/pandoc/releases/latest).
    -   **Linux**: `sudo apt-get install pandoc` (en Debian/Ubuntu) o consultar la guía de instalación.
    -   **Guía oficial de instalación**: [https://pandoc.org/installing.html](https://pandoc.org/installing.html)

## 📝 Personalización

-   Modifica `styles.css` para ajustar fuentes, márgenes y estilos del EPUB.
-   Para generar PDFs, es necesario configurar un motor de LaTeX (como `xelatex`) y ajustar los scripts de construcción según sea necesario.
