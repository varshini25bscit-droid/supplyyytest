/// Represents a shared supply item within SupplyShare.
class SupplyItem {
  const SupplyItem({
    required this.id,
    required this.title,
    required this.category,
    required this.quantity,
    this.isAvailable = true,
  });

  final String id;
  final String title;
  final String category;
  final int quantity;
  final bool isAvailable;
}
