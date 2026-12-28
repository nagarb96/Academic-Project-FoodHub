# Putting FoodHub online

GitHub stores the code. A host that can run a Dockerfile runs the app, and an online MySQL database holds the data.

1. Upload this project to GitHub. Do not upload the `target` folder.
2. Create an online MySQL database.
3. In `ecomm-setup.sql`, change the admin password first. If your database already has a name, remove the `CREATE DATABASE` and `USE` lines. Then import the file.
4. On your host, create a web service from the GitHub repository. It builds with the `Dockerfile`.
5. Add these environment variables on the host:

| Name | Value |
|---|---|
| `DB_URL` | `jdbc:mysql://HOST:PORT/DATABASE` (add `?useSSL=true` if the database requires SSL) |
| `DB_USER` | database user |
| `DB_PASSWORD` | database password |
| `CLOUDINARY_URL` | `cloudinary://API_KEY:API_SECRET@CLOUD_NAME` (only needed to upload product images) |

Never write these values into the code.

Passwords are stored as plain text in this academic project, so do not use a real password on the live site.
