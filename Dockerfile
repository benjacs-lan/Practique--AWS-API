# ---- Dependencias (Builder) ----
FROM python:3.12-slim AS builder

WORKDIR /app

# Instalar dependencias en un entorno virtual
COPY /app/requirements.txt .
RUN python -m venv /opt/venv
ENV PATH="/opt/venv/bin:$PATH"
RUN pip install --no-cache-dir -r requirements.txt

# ---- Imagen Final (Runtime) ----
FROM python:3.12-slim

# Crear usuario sin privilegios de root (práctica de seguridad)
RUN useradd -m -s /bin/bash appuser

WORKDIR /app

# Copiar el entorno virtual con las dependencias instaladas desde la etapa builder
COPY --from=builder --chown=appuser:appuser /opt/venv /opt/venv

# Asegurar que se usen los binarios del entorno virtual
ENV PATH="/opt/venv/bin:$PATH"

# Copiar el código de la aplicación
COPY --chown=appuser:appuser ./app /app

# Cambiar al usuario sin privilegios
USER appuser

# Exponer el puerto 8000 (puertos < 1024 requieren root)
EXPOSE 8000

# Ejecutar FastAPI usando uvicorn
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
