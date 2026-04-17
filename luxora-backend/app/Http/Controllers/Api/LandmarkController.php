<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Landmark;
use Illuminate\Http\Request;

class LandmarkController extends Controller
{
    public function index()
    {
        return response()->json(Landmark::all());
    }

    public function show($id)
    {
        $landmark = Landmark::findOrFail($id);
        
        $isFavorited = false;
        if (auth('sanctum')->check()) {
            $isFavorited = auth('sanctum')->user()->favoriteLandmarks()->where('landmark_id', $id)->exists();
        }

        $landmark->is_favorited = $isFavorited;

        return response()->json($landmark);
    }

    public function store(Request $request)
    {
        $request->validate([
            'name' => 'required|string|max:255',
            'description' => 'nullable|string',
            'location' => 'nullable|string|max:255',
            'latitude' => 'nullable|numeric',
            'longitude' => 'nullable|numeric',
            'image_url' => 'nullable|url',
        ]);
        $landmark = Landmark::create($request->only(['name', 'description', 'location', 'latitude', 'longitude', 'image_url']));
        return response()->json($landmark, 201);
    }

    public function update(Request $request, $id)
    {
        $landmark = Landmark::findOrFail($id);
        $request->validate([
            'name' => 'sometimes|string|max:255',
            'description' => 'nullable|string',
            'location' => 'nullable|string|max:255',
            'latitude' => 'nullable|numeric',
            'longitude' => 'nullable|numeric',
            'image_url' => 'nullable|url',
        ]);
        $landmark->update($request->only(['name', 'description', 'location', 'latitude', 'longitude', 'image_url']));
        return response()->json($landmark);
    }

    public function destroy($id)
    {
        $landmark = Landmark::findOrFail($id);
        $landmark->delete();
        return response()->json(['message' => 'Landmark deleted.'], 200);
    }

    public function scan(Request $request)
    {
        $request->validate([
            'image' => 'required|image|max:10240', // 10MB max
        ]);

        // Placeholder for external AI service integration
        // In a real scenario, we would send the image to an OCR/Recognition API

        // Simulating a response
        return response()->json([
            'message' => 'Image scanned successfully',
            'recognized_text' => 'Sample Hieroglyphic Text',
            'translation' => 'Sample Translation',
            'landmark_name' => 'Luxor Temple',
            'confidence' => 0.95,
        ]);
    }
}
