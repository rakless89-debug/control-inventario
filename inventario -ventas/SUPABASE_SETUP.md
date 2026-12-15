# Configuracion de Supabase

## 1. Crear el proyecto

1. Abre https://supabase.com y crea una cuenta.
2. Crea un proyecto nuevo.
3. Espera a que termine de aprovisionarse.

## 2. Crear las tablas

1. En el proyecto, abre **SQL Editor**.
2. Abre el archivo `supabase.sql` de esta carpeta.
3. Ejecuta todo el script.

El script crea:

- `inversiones`: nombre y monto invertido por usuario.
- `productos`: inventario y ventas asociados a cada inversion.
- Reglas RLS: cada usuario solo puede ver y modificar sus propios registros.

## 3. Configurar inicio de sesion

1. Abre **Authentication > Providers**.
2. Activa **Email**.
3. En **Authentication > URL Configuration**, configura la URL local o publica del sitio.

## 4. Obtener claves

1. Abre **Project Settings > API**.
2. Copia:
   - **Project URL**.
   - **anon public key**.

No uses ni publiques la `service_role key`.

## 5. Conectar la pagina

Pegare esas dos claves en la configuracion de la pagina para cargar el SDK de Supabase y reemplazar `localStorage` por la base de datos.
