import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uuid/uuid.dart';
import '../models/report_model.dart';

class ReportViewModel extends ChangeNotifier {
  // Lista de ocorrências (Simulando um banco de dados local)
  final List<ReportModel> _reports = [];
  List<ReportModel> get reports => List.unmodifiable(_reports);

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  // Variáveis do formulário atual
  String? _currentMediaPath;
  MediaType _currentMediaType = MediaType.none;

  String? get currentMediaPath => _currentMediaPath;
  MediaType get currentMediaType => _currentMediaType;

  final ImagePicker _picker = ImagePicker();

  // Selecionar Imagem
  Future<void> pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.camera); // Ou gallery
    if (image != null) {
      _currentMediaPath = image.path;
      _currentMediaType = MediaType.image;
      notifyListeners();
    }
  }

  // Selecionar Vídeo
  Future<void> pickVideo() async {
    final XFile? video = await _picker.pickVideo(source: ImageSource.camera);
    if (video != null) {
      _currentMediaPath = video.path;
      _currentMediaType = MediaType.video;
      notifyListeners();
    }
  }

  // Salvar Ocorrência
  Future<void> addReport(String description) async {
    if (description.isEmpty) return;

    _isLoading = true;
    notifyListeners();

    // Simula delay de envio para servidor
    await Future.delayed(const Duration(seconds: 1));

    final newReport = ReportModel(
      id: const Uuid().v4(),
      description: description,
      mediaPath: _currentMediaPath,
      mediaType: _currentMediaType,
      timestamp: DateTime.now(),
    );

    _reports.insert(0, newReport); // Adiciona no topo da lista
    
    // Limpa o formulário
    _currentMediaPath = null;
    _currentMediaType = MediaType.none;
    _isLoading = false;
    notifyListeners();
  }
}