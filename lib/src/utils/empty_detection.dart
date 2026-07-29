/// Detects whether [data] should be treated as empty for [ViewState.empty].
bool isDataEmpty(Object? data) {
  if (data == null) {
    return true;
  }
  if (data is String) {
    return data.isEmpty;
  }
  if (data is Iterable) {
    return data.isEmpty;
  }
  if (data is Map) {
    return data.isEmpty;
  }
  return false;
}
