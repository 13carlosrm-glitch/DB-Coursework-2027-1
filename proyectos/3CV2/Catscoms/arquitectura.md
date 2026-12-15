# Diagrama de Arquitectura — Gestorix

Este documento describe el despliegue real de **Gestorix** y el recorrido completo:
`Navegador → Sitio web / Túnel → Backend (Apache + PHP) → SGBD (PostgreSQL)`.

---

## 1. Despliegue en la nube (3.er parcial — Render + Neon + GitHub Pages)

```mermaid
flowchart LR
    U["Navegador del alumno / profesor<br/>(HTTPS)"]
    DNS["DNS / TLS administrado<br/>(onrender.com / neon.tech / github.io)"]
    GHP["GitHub Pages<br/>(Versión estática HTML/CSS/JS/JSON<br/>sin cold start)"]
    RND["Contenedor Docker en Render<br/>Apache 2.4 + PHP 8.2 (PDO_PGSQL)<br/>Escucha en $PORT dinámico"]
    DB["PostgreSQL 17 en Neon<br/>(Red privada / SSL sslmode=require)<br/>Base: gestorix · 26 tablas + 1 vista"]
    MAIL["Brevo API HTTPS (puerto 443)<br/>Verificación y recuperación"]

    U -->|"HTTPS (estático)"| GHP
    U -->|"HTTPS (app completa)"| DNS --> RND
    RND -->|"Consultas preparadas SQL<br/>vía DATABASE_URL (SSL)"| DB
    RND -.->|"Envío de enlaces (HTTPS 443)"| MAIL
```

| Componente | Tecnología y versión | Dónde corre | Ingreso de tráfico y exposición |
|---|---|---|---|
| **Cliente** | HTML5, CSS3, Vanilla JS (PWA) | Navegador del usuario | Pide vistas y endpoints JSON por HTTPS. |
| **Versión estática** | HTML/JS + 10 JSON estáticos | GitHub Pages | Sirve catálogos, horarios, profesores y PDFs sin servidor ni *cold start*. |
| **Servidor web + API** | Apache 2.4 + PHP 8.2 (`pdo_pgsql`) | Contenedor Docker (`Dockerfile`) en Render | Recibe tráfico HTTPS desde Render, aplica `apache/*.conf` (CSP, gzip, SPA) y ejecuta `src/api/*.php`. |
| **SGBD** | PostgreSQL 17 | Neon (nube administrada) | Permanece aislado de acceso web directo; solo acepta conexiones autenticadas por SSL. |

---

## 2. Despliegue con túnel local (2.º parcial — Docker PC + ngrok)

```mermaid
flowchart LR
    U["Navegador externo<br/>(HTTPS)"] -->|"HTTPS · dominio fijo ngrok"| NG["Nube ngrok → Túnel en PC<br/>(reenvía a 127.0.0.1:8080)"]
    NG -->|"HTTP + X-Forwarded-Proto/For"| WEB["Contenedor web (Docker)<br/>Apache + PHP 8.2<br/>127.0.0.1:8080 → :80"]
    WEB -->|"Red interna Docker (DB_HOST=db)<br/>Rol mínimo privilegio: gestorix_app"| DB["Contenedor db (Docker)<br/>PostgreSQL 17 (sin puerto público)"]
    ADM["Administrador en PC<br/>127.0.0.1:5051"] --> PGA["Contenedor pgadmin (Docker)<br/>pgAdmin 4"] -->|"Rol gestorix_admin"| DB
```
