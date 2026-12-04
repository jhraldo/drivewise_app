import '../entities/documento_archivo.dart';

// Contrato para elegir el archivo que se adjunta a un documento.
// Lo cumple DocumentoArchivoService (file_picker e image_picker).
abstract interface class ArchivosRepository {
  Future<DocumentoArchivo?> seleccionarPdf();

  Future<DocumentoArchivo?> seleccionarFotografia();

  Future<DocumentoArchivo?> tomarFotografia();
}
