# API TundaVenda (Laravel 10)

This folder contains a scaffold and instructions to create a Laravel 10 API for the TundaVenda mobile app.

Recommended workflow (Laragon):

1. Move or create the project inside Laragon `www` (e.g. `C:\laragon\www\api_tunda_venda`).
2. From Laragon terminal (or CMD/Powershell), run:

```bash
composer create-project laravel/laravel:^10.0 api_tunda_venda
cd api_tunda_venda
php artisan key:generate
```

3. Install packages for API/auth (example using Sanctum):

```bash
composer require laravel/sanctum
php artisan vendor:publish --provider="Laravel\Sanctum\SanctumServiceProvider"
php artisan migrate
```

4. Replace or merge the provided example controller, model and routes from this scaffold into the Laravel project (see `app/Http/Controllers/AuthController.php`, `app/Models/User.php`, `routes/api.php`).

5. Create DB and set `.env` accordingly, run migrations and seeders:

```bash
# configure .env (DB_DATABASE, DB_USERNAME, DB_PASSWORD)
php artisan migrate --seed
php artisan serve --host=0.0.0.0 --port=8000
```

6. API endpoints will be available at `http://localhost:8000/api/...`.

Files included in this scaffold (examples to copy into a real Laravel project):
- `app/Models/User.php` (customized for TundaVenda fields)
- `app/Http/Controllers/AuthController.php` (register/login/logout)
- `database/migrations/2026_01_01_000000_create_users_table.php` (example migration)
- `routes/api.php` (example routes)
- `.env.example` (sample env values)

If you want I can also generate these files directly inside your Laragon `www` folder if you give me permission to write there. Otherwise copy these into your Laravel installation after running `composer create-project`.
