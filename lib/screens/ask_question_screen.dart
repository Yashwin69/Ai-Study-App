import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:provider/provider.dart';
import '../services/ai_service.dart';
import '../models/note.dart';
import '../providers/notes_provider.dart';

class AskQuestionScreen extends StatefulWidget {
  const AskQuestionScreen({super.key});

  @override
  State<AskQuestionScreen> createState() => _AskQuestionScreenState();
}

class _AskQuestionScreenState extends State<AskQuestionScreen> {
  final TextEditingController _questionController = TextEditingController();
  String _responseText = '';
  bool _isLoading = false;

  @override
  void dispose() {
    _questionController.dispose();
    super.dispose();
  }

  Future<void> _askAi() async {
    final question = _questionController.text.trim();
    if (question.isEmpty) {
      return;
    }

    setState(() {
      _isLoading = true;
      _responseText = '';
    });

    try {
      final apiKey = dotenv.env['GEMINI_API_KEY'];
      if (apiKey == null || apiKey.isEmpty) {
        throw Exception('GEMINI_API_KEY not found in .env file');
      }

      final aiService = AIService(apiKey: apiKey);
      final response = await aiService.askQuestion(question);

      if (!mounted) {
        return;
      }

      setState(() {
        _isLoading = false;
        _responseText = response;
      });
    } catch (e) {
      if (!mounted) {
        return;
      }

      setState(() {
        _isLoading = false;
        _responseText = 'Error: ${e.toString()}';
      });
    }
  }

  // Save the AI response as a note
  Future<void> _saveNote() async {
    final question = _questionController.text.trim();
    if (question.isEmpty || _responseText.isEmpty) {
      return;
    }

    // Create a note from the question and response
    final note = Note()
      ..id = DateTime.now().millisecondsSinceEpoch.toString()
      ..title = question.length > 60 ? question.substring(0, 60) : question
      ..content = _responseText
      ..createdAt = DateTime.now().toIso8601String()
      ..isAiGenerated = true;

    // Save to database through provider
    await context.read<NotesProvider>().addNote(note);

    if (!mounted) {
      return;
    }

    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Note saved successfully!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ask Question'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _questionController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Enter your question',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _isLoading ? null : _askAi,
              child: const Text('Ask AI'),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: _isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : _responseText.isEmpty
                        ? const Center(
                            child: Text('AI response will appear here.'),
                          )
                        : SingleChildScrollView(
                            child: Text(
                              _responseText,
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ),
              ),
            ),
            // Show save button only when response is available and not loading
            if (_responseText.isNotEmpty && !_isLoading)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: ElevatedButton.icon(
                  onPressed: _saveNote,
                  icon: const Icon(Icons.bookmark),
                  label: const Text('Save as Note'),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
