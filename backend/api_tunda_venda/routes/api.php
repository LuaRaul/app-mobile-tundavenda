<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\AuthController;

Route::post('/register', [AuthController::class, 'register']);
Route::post('/login', [AuthController::class, 'login']);

Route::middleware('auth:sanctum')->group(function () {
    Route::post('/logout', [AuthController::class, 'logout']);

    // Example resource routes
    Route::apiResource('products', '\\App\\Http\\Controllers\\ProductController');
    Route::apiResource('reports', '\\App\\Http\\Controllers\\ReportController');
});
