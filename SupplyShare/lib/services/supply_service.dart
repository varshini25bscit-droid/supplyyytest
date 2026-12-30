import 'package:supplyshare/models/supply_item.dart';

/// Service contract for managing shared supplies.
abstract class SupplyService {
  /// Returns available supply items.
  Future<List<SupplyItem>> fetchSupplies();
}
