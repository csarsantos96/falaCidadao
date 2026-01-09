import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/report_viewmodel.dart';
import '../models/report_model.dart';

class CreateReportScreen extends StatefulWidget {
  const CreateReportScreen({super.key});

  @override
  State<CreateReportScreen> createState() => _CreateReportScreenState();
}

class _CreateReportScreenState extends State<CreateReportScreen> {
  final _descController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    // Usamos 'read' ou 'watch' dependendo se queremos reconstruir a tela
    final viewModel = context.watch<ReportViewModel>();

    return Scaffold(
      appBar: AppBar(title: const Text('Nova Ocorrência')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _descController,
              decoration: const InputDecoration(
                labelText: 'Descrição do problema',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 20),
            
            // Botões de Mídia
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: viewModel.pickImage,
                  icon: const Icon(Icons.camera_alt),
                  label: const Text('Foto'),
                ),
                ElevatedButton.icon(
                  onPressed: viewModel.pickVideo,
                  icon: const Icon(Icons.videocam),
                  label: const Text('Vídeo'),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Preview da Mídia Selecionada
            if (viewModel.currentMediaPath != null)
              Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(border: Border.all(color: Colors.grey)),
                child: viewModel.currentMediaType == MediaType.image
                    ? Image.file(File(viewModel.currentMediaPath!), fit: BoxFit.cover)
                    : const Center(child: Icon(Icons.video_file, size: 50, color: Colors.blue)),
              ),

            const Spacer(),
            
            // Botão Enviar
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: viewModel.isLoading
                    ? null
                    : () async {
                        await viewModel.addReport(_descController.text);
                        if (mounted) Navigator.pop(context); // Volta pra home
                      },
                child: viewModel.isLoading
                    ? const CircularProgressIndicator()
                    : const Text('ENVIAR DENÚNCIA'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}