<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\ChatMessage;
use Illuminate\Http\Request;

class ChatController extends Controller
{
    public function sendMessage(Request $request)
    {
        $request->validate([
            'message' => 'required|string',
        ]);

        // Save user message
        $userMessage = $request->user()->chatMessages()->create([
            'message' => $request->message,
            'is_bot' => false,
        ]);

        // Basic Arabic detection (checking for Arabic characters)
        $isArabic = preg_match('/[\x{0600}-\x{06FF}]/u', $request->message);

        if ($isArabic) {
            $botResponseText = "هذا رد تجريبي على رسالتك: " . $request->message;
        } else {
            $botResponseText = "This is a simulated response to: " . $request->message;
        }

        // Save bot response
        $botMessage = $request->user()->chatMessages()->create([
            'message' => $botResponseText,
            'is_bot' => true,
        ]);

        return response()->json([
            'user_message' => $userMessage,
            'bot_message' => $botMessage,
        ]);
    }

    public function history(Request $request)
    {
        return response()->json($request->user()->chatMessages()->orderBy('created_at', 'asc')->get());
    }
}
