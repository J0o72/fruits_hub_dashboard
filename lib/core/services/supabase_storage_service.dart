import 'dart:io';

import 'package:fruit_dashboard/core/services/storage_service.dart';
import 'package:path/path.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseStorageService implements StoarageService {
  @override
  Future<String> uploadFile(File file, String path) async {
    String filename = basename(file.path);

    var res = await Supabase.instance.client.storage
        .from('fruits_images')
        .upload('$path/_${DateTime.now()}$filename', file);

    final String publicUrl = Supabase.instance.client.storage
        .from('fruits_images')
        .getPublicUrl('$path/$filename.');

    return publicUrl;
  }
}
