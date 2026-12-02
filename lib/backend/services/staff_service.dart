import '../../auth_service.dart';
import '../../utils/jwt_utils.dart';
import '../models/sale.dart';
import '../models/staff.dart';
import 'api_service.dart';

class StaffService extends ApiService {
  final _authService = AuthService();
  Future<List<Staff>> getStaffList() async {
    final response = await get('/api/staff');
    return (response as List).map((e) => Staff.fromJson(e)).toList();
  }

  Future<Staff> createStaff(StaffInput input) async {
    final response = await post('/api/staff', body: input.toJson());
    return Staff.fromJson(response);
  }

  Future<Staff> getStaff(String id) async {
    final response = await get('/api/staff/$id');
    return Staff.fromJson(response);
  }

  Future<Staff> updateStaff(String id, StaffInput input) async {
    final response = await put('/api/staff/$id', body: input.toJson());
    return Staff.fromJson(response);
  }

  Future<void> deleteStaff(String id) async {
    await delete('/api/staff/$id');
  }

  Future<List<Sale>> getStaffTransactions(
    String id, {
    String? startDate,
    String? endDate,
  }) async {
    final queryParams = {
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
    };
    final response = await get(
      '/api/staff/$id/transactions',
      queryParams: queryParams,
    );
    return (response as List).map((e) => Sale.fromJson(e)).toList();
  }

  Future<Staff?> getCurrentStaff() async {
    final token = await _authService.getToken();
    if (token == null) return null;

    final sub = JwtUtils.getUserIdFromToken(token);
    if (sub == null) return null;

    try {
      return await getStaff(sub);
    } catch (e) {
      return null;
    }
  }
}
