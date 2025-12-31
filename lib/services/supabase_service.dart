import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  // TODO: Replace with your actual Supabase URL and Anon Key
  static const String supabaseUrl = 'https://blzgnrqaukpqrtkwjial.supabase.co';
  static const String supabaseAnonKey =
      'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImJsemducnFhdWtwcXJ0a3dqaWFsIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjcxNzI4NzYsImV4cCI6MjA4Mjc0ODg3Nn0.NAlhuyJRTuuh35D-cNiM_w6UqHJJW7NKDpg4vK1Vews';

  static final SupabaseClient client = Supabase.instance.client;

  static Future<void> initialize() async {
    await Supabase.initialize(
      url: supabaseUrl,
      anonKey: supabaseAnonKey,
    );
  }
}
