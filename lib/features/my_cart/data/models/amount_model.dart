class AmountModel {
  final String total;
  final String currency;
  final DetailsModel details;

  AmountModel({
    required this.total,
    required this.currency,
    required this.details,
  });

  factory AmountModel.fromJson(Map<String, dynamic> json) {
    return AmountModel(
      total: json['total'].toString(),
      currency: json['currency'],
      details: DetailsModel.fromJson(json['details']),
    );
  }

  Map<String, dynamic> toJson() {
    return {'total': total, 'currency': currency, 'details': details.toJson()};
  }
}

class DetailsModel {
  final String subtotal;
  final String shipping;
  final int shippingDiscount;

  DetailsModel({
    required this.subtotal,
    required this.shipping,
    required this.shippingDiscount,
  });

  factory DetailsModel.fromJson(Map<String, dynamic> json) {
    return DetailsModel(
      subtotal: json['subtotal'].toString(),
      shipping: json['shipping'].toString(),
      shippingDiscount: json['shipping_discount'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'subtotal': subtotal,
      'shipping': shipping,
      'shipping_discount': shippingDiscount,
    };
  }
}
