Laravel API backend (minimal scaffold)

Setup (require Composer + PHP + MySQL):

1. Create project (or use this scaffold directory):

   composer create-project laravel/laravel backend

2. Install Sanctum for API authentication:

   cd backend
   composer require laravel/sanctum
   php artisan vendor:publish --provider="Laravel\Sanctum\SanctumServiceProvider"
   php artisan migrate

3. Configure `.env` with your MySQL credentials and `APP_URL`.

4. Run the server:

   php artisan serve

API endpoints (examples):
- POST /api/register -> register a user (name, email, password)
- POST /api/login -> returns Sanctum token
- GET /api/products -> list products (public)
- POST /api/reports/sync -> sync a report from client

Notes:
- This folder contains example models, migrations and controllers to copy into a Laravel project if you scaffolded a full project with Composer.
- After copying, run `php artisan migrate` to create tables.
