class ItemListModel {
  final List<ItemModel> items;
  final ShippingAddress? shippingAddress;

  ItemListModel({required this.items, this.shippingAddress});

  factory ItemListModel.fromJson(Map<String, dynamic> json) {
    return ItemListModel(
      items: (json['items'] as List)
          .map((item) => ItemModel.fromJson(item))
          .toList(),
      shippingAddress: json['shipping_address'] != null
          ? ShippingAddress.fromJson(json['shipping_address'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'items': items.map((item) => item.toJson()).toList(),
      if (shippingAddress != null)
        'shipping_address': shippingAddress!.toJson(),
    };
  }
}

class ItemModel {
  final String name;
  final int quantity;
  final String price;
  final String currency;

  ItemModel({
    required this.name,
    required this.quantity,
    required this.price,
    required this.currency,
  });

  factory ItemModel.fromJson(Map<String, dynamic> json) {
    return ItemModel(
      name: json['name'] as String,
      quantity: json['quantity'] as int,
      price: json['price'] as String,
      currency: json['currency'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'quantity': quantity,
      'price': price,
      'currency': currency,
    };
  }
}

class ShippingAddress {
  final String recipientName;
  final String line1;
  final String line2;
  final String city;
  final String countryCode;
  final String postalCode;
  final String phone;
  final String state;

  ShippingAddress({
    required this.recipientName,
    required this.line1,
    required this.line2,
    required this.city,
    required this.countryCode,
    required this.postalCode,
    required this.phone,
    required this.state,
  });

  factory ShippingAddress.fromJson(Map<String, dynamic> json) {
    return ShippingAddress(
      recipientName: json['recipient_name'] as String,
      line1: json['line1'] as String,
      line2: json['line2'] as String,
      city: json['city'] as String,
      countryCode: json['country_code'] as String,
      postalCode: json['postal_code'] as String,
      phone: json['phone'] as String,
      state: json['state'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'recipient_name': recipientName,
      'line1': line1,
      'line2': line2,
      'city': city,
      'country_code': countryCode,
      'postal_code': postalCode,
      'phone': phone,
      'state': state,
    };
  }
}
