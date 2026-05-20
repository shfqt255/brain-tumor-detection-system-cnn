import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../services/api_service.dart';
import '../widgets/drop_zone.dart';
import '../widgets/result_card.dart';
import '../widgets/status_chip.dart';

enum PredictState { idle, loading, success, error }

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  File? _selectedFile;
  String? _result;
  String? _errorMsg;
  PredictState _state = PredictState.idle;
  bool _serverOnline = false;

  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
    _checkServer();
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  Future<void> _checkServer() async {
    try {
      await ApiService.getHome();
      if (mounted) setState(() => _serverOnline = true);
    } catch (_) {
      if (mounted) setState(() => _serverOnline = false);
    }
  }

  Future<void> _pickFile() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        _selectedFile = File(picked.path);
        _result = null;
        _errorMsg = null;
        _state = PredictState.idle;
      });
    }
  }

  Future<void> _pickFileFromCamera() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.camera);
    if (picked != null) {
      setState(() {
        _selectedFile = File(picked.path);
        _result = null;
        _errorMsg = null;
        _state = PredictState.idle;
      });
    }
  }

  Future<void> _predict() async {
    if (_selectedFile == null) return;
    setState(() {
      _state = PredictState.loading;
      _result = null;
      _errorMsg = null;
    });

    try {
      final result = await ApiService.predict(_selectedFile!);
      setState(() {
        _result = result;
        _state = PredictState.success;
      });
    } catch (e) {
      setState(() {
        _errorMsg = e.toString().replaceFirst('Exception: ', '');
        _state = PredictState.error;
      });
    }
  }

  void _reset() {
    setState(() {
      _selectedFile = null;
      _result = null;
      _errorMsg = null;
      _state = PredictState.idle;
    });
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0F),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 32, 24, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── Header ──────────────────────────────────────────
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'PREDICT',
                              style: TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 8,
                                color: cs.primary,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'ML Inference Engine',
                              style: TextStyle(
                                fontSize: 12,
                                letterSpacing: 3,
                                color: Colors.white38,
                              ),
                            ),
                          ],
                        ),
                        StatusChip(
                          online: _serverOnline,
                          onRefresh: _checkServer,
                        ),
                      ],
                    ),

                    const SizedBox(height: 36),

                    // ── Drop zone / preview ───────────────────────────
                    DropZone(
                      file: _selectedFile,
                      onPickGallery: _pickFile,
                      onPickCamera: _pickFileFromCamera,
                      onClear: _reset,
                    ),

                    const SizedBox(height: 24),

                    // ── Action buttons ────────────────────────────────
                    if (_selectedFile != null && _state != PredictState.loading)
                      _PredictButton(onTap: _predict),

                    if (_state == PredictState.loading)
                      const _LoadingIndicator(),

                    const SizedBox(height: 24),

                    // ── Result / error ────────────────────────────────
                    if (_state == PredictState.success && _result != null)
                      ResultCard(result: _result!),

                    if (_state == PredictState.error && _errorMsg != null)
                      _ErrorCard(message: _errorMsg!),

                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Predict button ─────────────────────────────────────────────────────────

class _PredictButton extends StatelessWidget {
  final VoidCallback onTap;
  const _PredictButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [cs.primary, cs.secondary],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: cs.primary.withOpacity(0.35),
              blurRadius: 20,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(12),
            child: const Center(
              child: Text(
                'RUN PREDICTION',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 4,
                  color: Colors.black,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ── Loading indicator ──────────────────────────────────────────────────────

class _LoadingIndicator extends StatelessWidget {
  const _LoadingIndicator();

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: cs.primary,
            ),
          ),
          const SizedBox(width: 16),
          Text(
            'PROCESSING...',
            style: TextStyle(
              fontSize: 13,
              letterSpacing: 4,
              color: cs.primary,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Error card ─────────────────────────────────────────────────────────────

class _ErrorCard extends StatelessWidget {
  final String message;
  const _ErrorCard({required this.message});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1A0A0A),
        border: Border.all(color: Colors.red.withOpacity(0.4)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.error_outline, color: Colors.redAccent, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(
                color: Colors.redAccent,
                fontSize: 13,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
