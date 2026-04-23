<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Translation;
use App\Support\PublicMediaUrl;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;

class TranslationController extends Controller
{
    public function index(Request $request)
    {
        return response()->json(
            $request->user()->translations()->latest()->get()
        );
    }

    public function store(Request $request)
    {
        $request->validate([
            'image' => 'required|image|max:5120',
            'translated_text' => 'required|string',
        ]);

        $path = $request->file('image')->store('translations', 'public');

        $translation = $request->user()->translations()->create([
            'image_url' => PublicMediaUrl::absolute($path),
            'translated_text' => $request->input('translated_text'),
            'original_text' => $request->input('original_text'),
            'confidence_score' => $request->input('confidence_score'),
        ]);

        return response()->json($translation, 201);
    }

    public function show(Request $request, $id)
    {
        $translation = $request->user()->translations()->findOrFail($id);
        return response()->json($translation);
    }

    public function destroy(Request $request, $id)
    {
        $translation = $request->user()->translations()->findOrFail($id);

        $this->deleteStoredImageIfPossible($translation->image_url);
        $translation->delete();

        return response()->json(['message' => 'Translation deleted.']);
    }

    private function deleteStoredImageIfPossible(?string $imageUrl): void
    {
        if (!$imageUrl) {
            return;
        }

        // Expected: http(s)://<host>/storage/<relative-path>
        $path = parse_url($imageUrl, PHP_URL_PATH);
        if (!$path) {
            return;
        }

        $marker = '/storage/';
        $pos = strpos($path, $marker);
        if ($pos === false) {
            return;
        }

        $relative = ltrim(substr($path, $pos + strlen($marker)), '/');
        if ($relative === '') {
            return;
        }

        Storage::disk('public')->delete($relative);
    }
}
