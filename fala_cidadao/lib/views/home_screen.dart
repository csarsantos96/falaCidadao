import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../viewmodels/report_viewmodel.dart';
import '../models/report_model.dart';
import 'create_report_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<ReportViewModel>();

    return Scaffold(
      appBar: AppBar(title: const Text('Cidadão Repórter')),
      body: viewModel.reports.isEmpty
          ? const Center(child: Text('Nenhuma ocorrência registrada.'))
          : ListView.builder(
              itemCount: viewModel.reports.length,
              itemBuilder: (ctx, index) {
                final report = viewModel.reports[index];
                return Card(
                  margin: const EdgeInsets.all(8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Se tiver imagem, mostra preview
                      if (report.mediaType == MediaType.image && report.mediaPath != null)
                        Image.file(
                          File(report.mediaPath!),
                          height: 200,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      // Se for vídeo, mostra ícone (simplificado para MVP)
                      if (report.mediaType == MediaType.video)
                        Container(
                          height: 150,
                          color: Colors.black12,
                          child: const Center(child: Icon(Icons.play_circle, size: 50)),
                        ),
                      
                      Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              report.description,
                              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              DateFormat('dd/MM/yyyy HH:mm').format(report.timestamp),
                              style: TextStyle(color: Colors.grey[600]),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const CreateReportScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}