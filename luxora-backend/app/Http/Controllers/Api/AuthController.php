<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Storage;
use Illuminate\Validation\ValidationException;

class AuthController extends Controller
{
    public function register(Request $request)
    {
        $request->validate([
            'name' => 'required|string|max:255',
            'email' => 'required|string|email|max:255|unique:users',
            'password' => 'required|string|min:8|confirmed',
            'nationality' => 'nullable|string|max:100',
            'role' => 'nullable|string|in:user,admin',
            'admin_secret' => 'required_if:role,admin|prohibited_unless:role,admin|nullable|string',
        ]);

        $role = 'user';

        if ($request->input('role') === 'admin') {
            $configuredSecret = config('services.admin_register_secret');

            if (! is_string($configuredSecret) || trim($configuredSecret) === '') {
                throw ValidationException::withMessages([
                    'admin_secret' => ['Admin registration is disabled on this server.'],
                ]);
            }

            $provided = (string) $request->input('admin_secret', '');

            if (! hash_equals($configuredSecret, $provided)) {
                throw ValidationException::withMessages([
                    'admin_secret' => ['Invalid admin secret.'],
                ]);
            }

            $role = 'admin';
        }

        $user = User::create([
            'name' => $request->name,
            'email' => $request->email,
            'password' => Hash::make($request->password),
            'nationality' => $request->nationality,
        ]);
        $user->forceFill(['role' => $role])->save();

        $token = $user->createToken('auth_token')->plainTextToken;

        return response()->json([
            'access_token' => $token,
            'token_type' => 'Bearer',
            'user' => $user,
        ]);
    }

    public function login(Request $request)
    {
        $request->validate([
            'email' => 'required|string|email',
            'password' => 'required|string',
        ]);

        $user = User::where('email', $request->email)->first();

        if (! $user || ! Hash::check($request->password, $user->password)) {
            throw ValidationException::withMessages([
                'email' => ['Invalid credentials'],
            ]);
        }
        if ($user->role === 'blocked') {
            throw ValidationException::withMessages([
                'email' => ['This account has been blocked.'],
            ]);
        }

        $token = $user->createToken('auth_token')->plainTextToken;

        return response()->json([
            'access_token' => $token,
            'token_type' => 'Bearer',
            'user' => $user,
        ]);
    }

    public function logout(Request $request)
    {
        $request->user()->currentAccessToken()->delete();

        return response()->json(['message' => 'Logged out successfully']);
    }

    public function updateProfile(Request $request)
    {
        $request->validate([
            'name' => 'sometimes|required|string|max:255',
            'nationality' => 'nullable|string|max:100',
            'password' => 'nullable|string|min:8|confirmed',
            'avatar' => 'nullable|image|mimes:jpeg,jpg,png,gif,webp|max:2048',
        ]);

        $user = $request->user();
        if ($request->filled('name')) {
            $user->name = $request->name;
        }
        if ($request->has('nationality')) {
            $user->nationality = $request->nationality;
        }
        if ($request->filled('password')) {
            $user->password = Hash::make($request->password);
        }
        if ($request->hasFile('avatar')) {
            if ($user->avatar) {
                Storage::disk('public')->delete($user->avatar);
            }
            $user->avatar = $request->file('avatar')->store('avatars', 'public');
        }
        $user->save();

        return response()->json(['user' => $user]);
    }
}
