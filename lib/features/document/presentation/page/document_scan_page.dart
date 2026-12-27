
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:scan/core/di/injection.dart';
import 'package:scan/features/document/presentation/cubit/document_cubit.dart';
import 'package:scan/features/document/presentation/cubit/document_state.dart';

class DocumentScanPage extends StatelessWidget {
  const DocumentScanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<DocumentCubit>(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Document Scanner'),
        ),
        body: BlocConsumer<DocumentCubit, DocumentState>(
          listener: (context, state) {
            if (state is DocumentStateFailure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.red,
                ),
              );

              context.read<DocumentCubit>().resetState();
            }
          },
          builder: (context, state) {
            switch (state) {
              case DocumentStateInitial():
                return Center(
                  child: ElevatedButton(
                    onPressed: () {
                      context.read<DocumentCubit>().scanDocument();
                    },
                    child: const Text('Camera'),
                  ),
                );

              case DocumentStateLoading():
                return const Center(
                  child: CircularProgressIndicator(),
                );

              case DocumentStateSuccess():
                return Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Expanded(
                        child: Image.file(
                          state.file,
                          fit: BoxFit.contain,
                          gaplessPlayback: true,
                          errorBuilder: (context, error, stackTrace) {
                            return const Center(
                              child: Text(
                                'Unable to display scanned image',
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          const SizedBox(width: 12),
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () {
                                context
                                    .read<DocumentCubit>()
                                    .scanDocument();
                              },
                              child: const Text('Scan Again'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );

              case DocumentStateFailure():
                return const SizedBox.shrink();
                default:
                return const SizedBox.shrink();
            }
          },
        ),
      ),
    );
  }
}
