import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/order.dart';

part 'order_provider.g.dart';

class OrderState {
  final List<Order> orders;
  final bool isLoading;
  final String? error;

  OrderState({
    this.orders = const [],
    this.isLoading = false,
    this.error,
  });

  OrderState copyWith({
    List<Order>? orders,
    bool? isLoading,
    String? error,
  }) {
    return OrderState(
      orders: orders ?? this.orders,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}

@riverpod
class OrderNotifier extends _$OrderNotifier {
  @override
  OrderState build() => OrderState();

  void setOrders(List<Order> orders) {
    state = state.copyWith(orders: orders);
  }

  void addOrder(Order order) {
    state = state.copyWith(orders: [order, ...state.orders]);
  }

  void updateOrder(Order order) {
    final orders = state.orders.map((o) => o.id == order.id ? order : o).toList();
    state = state.copyWith(orders: orders);
  }

  void setLoading(bool loading) {
    state = state.copyWith(isLoading: loading);
  }

  void setError(String? error) {
    state = state.copyWith(error: error);
  }
}
