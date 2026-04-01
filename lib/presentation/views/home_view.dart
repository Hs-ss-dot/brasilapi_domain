import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/domain_viewmodel.dart';
import 'widgets/domain_result_card.dart';
import 'widgets/search_history_tile.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final _controller = TextEditingController();
  final _focusNode = FocusNode();

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _search(DomainViewModel vm) {
    _focusNode.unfocus();
    vm.search(_controller.text);
  }

  void _fillFromHistory(String domain, DomainViewModel vm) {
    _controller.text = domain;
    vm.search(domain);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<DomainViewModel>(
      builder: (context, vm, _) {
        return Scaffold(
          backgroundColor: Theme.of(context).colorScheme.surface,
          appBar: AppBar(
            title: const Text(
              'Consulta de Domínios',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            centerTitle: true,
            actions: [
              if (vm.searchHistory.isNotEmpty)
                IconButton(
                  icon: const Icon(Icons.delete_outline_rounded),
                  tooltip: 'Limpar histórico',
                  onPressed: () {
                    vm.clearHistory();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Histórico limpo.')),
                    );
                  },
                ),
            ],
          ),
          body: GestureDetector(
            onTap: _focusNode.unfocus,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Search field
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _controller,
                          focusNode: _focusNode,
                          textInputAction: TextInputAction.search,
                          keyboardType: TextInputType.url,
                          autocorrect: false,
                          onSubmitted: (_) => _search(vm),
                          decoration: InputDecoration(
                            hintText: 'Ex: google.com.br',
                            labelText: 'Domínio',
                            prefixIcon:
                                const Icon(Icons.search_rounded, size: 20),
                            suffixIcon: _controller.text.isNotEmpty
                                ? IconButton(
                                    icon: const Icon(Icons.clear_rounded,
                                        size: 18),
                                    onPressed: () {
                                      _controller.clear();
                                      vm.reset();
                                    },
                                  )
                                : null,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onChanged: (_) => setState(() {}),
                        ),
                      ),
                      const SizedBox(width: 10),
                      FilledButton(
                        onPressed: vm.isLoading ? null : () => _search(vm),
                        style: FilledButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 18),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: vm.isLoading
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Text('Buscar'),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Loading indicator
                  if (vm.isLoading)
                    const Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 40),
                        child: Column(
                          children: [
                            CircularProgressIndicator(),
                            SizedBox(height: 16),
                            Text('Consultando domínio...'),
                          ],
                        ),
                      ),
                    ),

                  // Error state
                  if (vm.hasError && !vm.isLoading)
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.red.shade50,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.red.shade200),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.error_outline_rounded,
                              color: Colors.red.shade700),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              vm.errorMessage ?? 'Erro desconhecido.',
                              style: TextStyle(color: Colors.red.shade800),
                            ),
                          ),
                        ],
                      ),
                    ),

                  // Result
                  if (vm.hasResult && !vm.isLoading) ...[
                    DomainResultCard(domain: vm.domain!),
                  ],

                  // History
                  if (vm.searchHistory.isNotEmpty &&
                      vm.state == DomainViewState.idle) ...[
                    const SizedBox(height: 8),
                    Text(
                      'Histórico de buscas',
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                            color: Theme.of(context)
                                .colorScheme
                                .onSurfaceVariant,
                          ),
                    ),
                    const SizedBox(height: 8),
                    ...vm.searchHistory.map(
                      (d) => SearchHistoryTile(
                        domain: d,
                        onTap: () => _fillFromHistory(d, vm),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}