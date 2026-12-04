import 'dart:typed_data';

// Archivo (PDF o foto) que el usuario adjunta a un documento.
// Dart puro: sin Flutter ni paquetes de selección de archivos.
class DocumentoArchivo {
  const DocumentoArchivo({
    required this.bytes,
    required this.nombre,
    required this.mimeType,
  });

  final Uint8List bytes;
  final String nombre;
  final String mimeType;
}
