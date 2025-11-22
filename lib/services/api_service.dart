class ApiService {
  Future<List<String>> fetchList() async {
    await Future.delayed(const Duration(milliseconds: 700));
    return ['Item A', 'Item B', 'Item C'];
  }
}
