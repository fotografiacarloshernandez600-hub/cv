# CV — Emmanuel Hidalgo Rios

## Archivos

| Archivo | Descripción |
|---|---|
| `index.html` | CV público |
| `admin.html` | Panel de administración |
| `supabase.js` | Cliente de base de datos (ya configurado) |
| `schema.sql` | Esquema SQL — ejecutar una sola vez en Supabase |
| `vercel.json` | Configuración de Vercel |

## Pasos para publicar

### 1. Crear las tablas en Supabase
- Entra a [supabase.com](https://supabase.com) → tu proyecto
- Ve a **SQL Editor → New query**
- Pega el contenido de `schema.sql` y haz clic en **Run**

### 2. Subir a GitHub
- Crea un repositorio nuevo en [github.com](https://github.com)
- Sube todos los archivos de esta carpeta (excepto `schema.sql` si prefieres)

### 3. Desplegar en Vercel
- Ve a [vercel.com/new](https://vercel.com/new)
- Importa tu repositorio de GitHub
- Haz clic en **Deploy** — listo en menos de 1 minuto

## URLs una vez publicado

- **CV público:** `https://tu-proyecto.vercel.app`
- **Panel admin:** `https://tu-proyecto.vercel.app/admin`

## Credenciales Supabase (ya configuradas en supabase.js)
- Project URL: `https://gfpdzmnmxrjsntfoajpj.supabase.co`
- Anon Key: configurada
