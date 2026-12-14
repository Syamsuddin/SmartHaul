<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;

/** Urutan baku: struktur Tim Induk lebih dulu, lalu data demo (docs/11). */
class DatabaseSeeder extends Seeder
{
    public function run(): void
    {
        $this->call([TimIndukSeeder::class, DemoSeeder::class]);
    }
}
