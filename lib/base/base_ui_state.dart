/// File Name :base_ui_satate.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 22-JULY-2022
/// Purpose : Auth bloc

class BaseUiState<T> {
  /// Holds error is state is [State.ERROR]
  dynamic error;

  /// Holds data is state is [State.COMPLETED]
  T? data;

  /// Holds current [State]
  State? _state;

  BaseUiState();

  /// Returns [BaseUiState] with [State.LOADING]
  BaseUiState.loading() : _state = State.LOADING;

  /// Returns [BaseUiState] with [State.COMPLETED]
  BaseUiState.completed({required this.data}) : _state = State.COMPLETED;

  /// Returns [BaseUiState] with [State.ERROR]
  BaseUiState.error(this.error) : _state = State.ERROR;

  /// Returns true if the current [state] is [State.LOADING]
  bool isLoading() => _state == State.LOADING;

  /// Returns true if the current [state] is [State.COMPLETED]
  bool isCompleted() => _state == State.COMPLETED;

  /// Returns true if the current [state] is [State.ERROR]
  bool isError() => _state == State.ERROR;

  @override
  String toString() {
    return 'State is $_state';
  }
}

/// UI States
enum State { LOADING, COMPLETED, ERROR }
