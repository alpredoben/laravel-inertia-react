<?php

use Illuminate\Support\Facades\Route;
use Inertia\Inertia;

Route::get('/', function () {
    return Inertia::render('Welcome', [
        'message' => 'Selamat datang! Aplikasi berjalan dengan Docker + NginX + PostgreSQL',
        'laravelVersion' => app()->version(),
        'phpVersion' => phpversion(),
    ]);
});

Route::get('/dashboard', function () {
    return Inertia::render('Dashboard');
}); //->middleware(['auth', 'verified'])->name('dashboard');
