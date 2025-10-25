# ⚽ Base de Datos - Gestión Deportiva 

Este proyecto implementa una base de datos relacional en **MySQL** para administrar la información de un club deportivo amateur.  
El sistema permite gestionar jugadores, programas de entrenamiento, eventos, patrocinadores, equipos, sedes, recursos y personal de apoyo.

---

## 🧩 Descripción del Proyecto

El archivo **`futbol.sql`** crea el esquema **`deportes_sql`**, que centraliza toda la información necesaria para la gestión del club.  
Su estructura está pensada para garantizar integridad de datos, trazabilidad y facilidad de análisis.

El modelo abarca los siguientes procesos principales:

- Registro completo de **jugadores**, incluyendo datos personales, posición y categoría.  
- Organización de **programas de entrenamiento** y **sesiones** con control de asistencia y rendimiento.  
- Planificación de **eventos deportivos** (torneos y amistosos) y su relación con **equipos, patrocinadores y personal**.  
- Administración de **sedes deportivas**, recursos e infraestructura.  
- Evaluación del **rendimiento individual** en cada sesión o evento.

---

## 📑 Estructura del Esquema

El esquema **`deportes_sql`** contiene **15 tablas** principales relacionadas por claves foráneas:

| Categoría | Tablas |
|------------|--------|
|  **Personas** | `jugador`, `personal` |
|  **Entrenamiento** | `programa_entrenamiento`, `sesion_entrenamiento`, `rendimiento_jugador`, `jugador_programa` |
|  **Competencias y Eventos** | `evento_deportivo`, `jugador_evento`, `evento_equipo`, `evento_patrocinador`, `evento_personal` |
|  **Infraestructura** | `sede`, `recurso` |
|  **Equipos y Patrocinio** | `equipo`, `patrocinador` |

---

## ✨ Relaciones Destacadas

- Cada **jugador** puede inscribirse en múltiples **programas de entrenamiento** (`jugador_programa`).  
- Un **programa** incluye varias **sesiones de entrenamiento**, donde se mide el **rendimiento del jugador**.  
- Los **eventos deportivos** se asocian con **equipos**, **patrocinadores** y **personal** de apoyo (árbitros, comisarios o voluntarios).  
- Las **sedes** alojan recursos deportivos y sirven como lugares para los eventos.  
- Cada **recurso** está vinculado a una sede específica, con control de disponibilidad y mantenimiento.

---

## ⚙️ Requisitos

- **MySQL 8.0 o superior**  
- Editor o cliente SQL compatible (por ejemplo: MySQL Workbench, DBeaver, HeidiSQL o VS Code con la extensión SQL Tools)

---

## 📌 Instrucciones de Uso

1. **Clona o descarga** este repositorio:
   ```bash
   git clone https://github.com/Dayana196/Deportes_Amateur.git
   ```

2. **Abre el archivo del script:**
   ```bash
   futbol.sql
   ```

3. **Ejecuta el script en MySQL:**
   ```sql
   SOURCE ./futbol.sql;
   ```

4. **Verifica la creación del esquema:**
   ```sql
   SHOW DATABASES;
   USE deportes_sql;
   SHOW TABLES;
   ```

---

## 🎯 Objetivo del Proyecto

Proporcionar un modelo de base de datos funcional y escalable que permita a un club deportivo gestionar su información de forma eficiente, asegurando la integridad de los datos y facilitando futuros desarrollos en software de gestión deportiva.

---

## 👥 Créditos

**Proyecto Académico – Gestión Deportiva (MySQL)**    
📆 Año 2025  
💗Autora: *Dayana Barbosa*
