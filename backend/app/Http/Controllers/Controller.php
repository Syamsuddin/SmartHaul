<?php

namespace App\Http\Controllers;

use Illuminate\Foundation\Auth\Access\AuthorizesRequests;

abstract class Controller
{
    // Policy per peran & lingkup ditegakkan di controller (docs/05, docs/21).
    use AuthorizesRequests;
}
