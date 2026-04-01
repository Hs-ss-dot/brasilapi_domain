import 'package:flutter/foundation.dart';
import '../../data/models/domain_model.dart';
import '../../data/repositories/domain_repository.dart';

enum DomainViewState { idle, loading, success, error }

class DomainViewModel extends ChangeNotifier {
  final DomainRepository _repository;

  DomainViewModel({DomainRepository? repository})
      : _repository = repository ?? DomainRepository();

  DomainViewState _state = DomainViewState.idle;
  DomainModel? _domain;
  String? _errorMessage;
  final List<String> _searchHistory = [];

  DomainViewState get state => _state;
  DomainModel? get domain => _domain;
  String? get errorMessage => _errorMessage;
  List<String> get searchHistory => List.unmodifiable(_searchHistory);

  bool get isLoading => _state == DomainViewState.loading;
  bool get hasResult => _state == DomainViewState.success && _domain != null;
  bool get hasError => _state == DomainViewState.error;

  Future<void> search(String rawDomain) async {
    final domain = rawDomain.trim().toLowerCase();

    if (!_isValidDomain(domain)) {
      _setState(DomainViewState.error);
      _errorMessage = 'Domínio inválido. Use o formato: meusite.com.br';
      notifyListeners();
      return;
    }

    _setState(DomainViewState.loading);
    _errorMessage = null;
    notifyListeners();

    try {
      final result = await _repository.fetchDomain(domain);
      _domain = result;
      _addToHistory(domain);
      _setState(DomainViewState.success);
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      _setState(DomainViewState.error);
    } finally {
      notifyListeners();
    }
  }

  void reset() {
    _state = DomainViewState.idle;
    _domain = null;
    _errorMessage = null;
    notifyListeners();
  }

  void clearHistory() {
    _searchHistory.clear();
    notifyListeners();
  }

  void _setState(DomainViewState state) => _state = state;

  void _addToHistory(String domain) {
    _searchHistory.remove(domain);
    _searchHistory.insert(0, domain);
    if (_searchHistory.length > 10) _searchHistory.removeLast();
  }

  bool _isValidDomain(String domain) {
    if (domain.isEmpty) return false;
    final regex = RegExp(
      r'^(?:[a-zA-Z0-9](?:[a-zA-Z0-9\-]{0,61}[a-zA-Z0-9])?\.)+[a-zA-Z]{2,}$',
    );
    return regex.hasMatch(domain);
  }
}