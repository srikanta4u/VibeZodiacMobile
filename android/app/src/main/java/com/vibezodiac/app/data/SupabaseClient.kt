package com.vibezodiac.app.data

import io.github.jan.supabase.createSupabaseClient
import io.github.jan.supabase.postgrest.Postgrest

object SupabaseClient {
    private const val SUPABASE_URL = "https://ywovuuomfblorpdwbyks.supabase.co"
    private const val SUPABASE_ANON_KEY = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Inl3b3Z1dW9tZmJsb3JwZHdieWtzIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzAwNzQwOTQsImV4cCI6MjA4NTY1MDA5NH0.6ozsbzzBHQILo4ud-QdX_lzYlJzTsaWgkgl1lymkawg"

    val client = createSupabaseClient(
        supabaseUrl = SUPABASE_URL,
        supabaseKey = SUPABASE_ANON_KEY
    ) {
        install(Postgrest)
    }
}
