Quick Laragon setup (recommended):

1. Open Laragon and stop services if running.
2. Copy or move this folder into `C:\laragon\www\api_tunda_venda`.
3. Open Laragon terminal (or CMD) and run:

```bash
cd C:\laragon\www\api_tunda_venda
composer install
cp .env.example .env
php artisan key:generate
php artisan migrate
php artisan serve --host=0.0.0.0 --port=8000
```

4. In Laravel `config/sanctum.php` and `config/cors.php` ensure your mobile app origin is allowed.

5. Use the provided `Postman_collection.json` to test `/api/register` and `/api/login` endpoints.

If you want, I can attempt to create the project directly at `C:\laragon\www\api_tunda_venda` now. Grant permission and confirm the Laragon path to proceed.
