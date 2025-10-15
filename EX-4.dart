enum DeliveryType { delivery, pickup }

class Customer {
  String name;
  String? address; // nullable, used only if delivery

  Customer({required this.name, this.address});

  Order placeOrder(List<Product> products, DeliveryType type) {
    return Order(customer: this, products: products, deliveryType: type);
  }
}

class Product {
  String name;
  double price;

  Product({required this.name, required this.price});

  void displayInfo() {
    print('Product: $name, Price: $price');
  }
}

class Order {
  Customer customer;
  List<Product> products = [];
  DeliveryType deliveryType;
  double totalAmount = 0;

  Order({
    required this.customer,
    required this.products,
    required this.deliveryType,
  }) {
    calculateTotal(); // automatically compute total on creation
  }

  // Add a product after order is created
  void addProduct(Product product) {
    products.add(product);
    calculateTotal(); // update total
  }

  // Calculate total price
  void calculateTotal() {
    totalAmount = products.fold(0, (sum, item) => sum + item.price);
  }

  // Display order summary
  void displayOrder() {
    print('Order for customer: ${customer.name}');
    print('Delivery type: $deliveryType');
    print('Products:');
    for (var p in products) {
      print('- ${p.name}: \$${p.price}');
    }
    print('Total amount: \$${totalAmount}');
  }
}

// Example usage
void main() {
  Product p1 = Product(name: 'Shoes', price: 50);
  Product p2 = Product(name: 'Hat', price: 20);

  Customer c1 = Customer(name: 'Somnang', address: 'Phnom Penh');

  Order o1 = c1.placeOrder([p1, p2], DeliveryType.delivery);

  o1.displayOrder();
}
