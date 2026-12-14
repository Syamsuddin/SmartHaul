<?php

namespace App\Http\Controllers\Api\V1;

use App\Actions\Auth\MasukPengguna;
use App\Http\Controllers\Controller;
use App\Http\Requests\Auth\LoginRequest;
use App\Http\Resources\PenggunaResource;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class AuthController extends Controller
{
    public function login(LoginRequest $request, MasukPengguna $masuk): JsonResponse
    {
        $hasil = $masuk(
            (string) $request->string('login'),
            (string) $request->string('password'),
            (string) $request->string('perangkat'),
            $request->header('X-Client') === 'web',
            $request->input('captcha'),
            $request->ip(),
        );

        return response()->json([
            'token' => $hasil['token'],
            'pengguna' => new PenggunaResource($hasil['pengguna']),
        ]);
    }

    public function logout(Request $request): JsonResponse
    {
        $request->user()->currentAccessToken()->delete();

        return response()->json(status: 204);
    }

    public function me(Request $request): PenggunaResource
    {
        return new PenggunaResource($request->user());
    }
}
