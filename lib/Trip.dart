class PackingItem {
  String category;
  String name;
  bool packed = false;

  PackingItem(this.category, this.name);
}

class Trip {
  String destination;
  int days;
  String weather;
  String type;
  int travelers;
  List<PackingItem> items = [];

  Trip(this.destination, this.days, this.weather, this.type, this.travelers) {
    if (destination.trim() == '' || days <= 0 || travelers <= 0) {
      throw Exception('invalid trip information');
    }
    addClothing();
    addShoes();
    addToiletries();
    addDocuments();
    addElectronics();
    addAccessories();
  }

  void add(String category, String name) {
    items.add(PackingItem(category, name));
  }

  void addClothing() {
    int count = days > 14 ? 14 : days;
    add('Clothing', 'Underwear ($count)');
    add('Clothing', 'Socks ($count pairs)');
    add('Clothing', 'Pajamas');
    if (weather == 'Sunny') {
      add('Clothing', 'Shorts');
      add('Clothing', 'Light T-shirts ($count)');
      add('Clothing', 'Light summer clothes');
    }
    else if (weather == 'Cold') {
      add('Clothing', 'Warm jacket');
      add('Clothing', 'Sweaters');
      add('Clothing', 'Thermal underwear');
      add('Clothing', 'Warm long pants');
    }
    else {
      add('Clothing', 'Raincoat');
      add('Clothing', 'Quick-dry pants');
      add('Clothing', 'Long-sleeve shirts');
    }
    if (type == 'Business') {
      add('Clothing', 'Formal shirts');
      add('Clothing', 'Suit or blazer');
    }
    else if (type == 'Adventure') {
      add('Clothing', 'Sportswear');
      add('Clothing', 'Hiking pants');
    }
    else {
      add('Clothing', 'Casual outfits');
      if (weather == 'Sunny') {
        add('Clothing', 'Swimsuit');
      }
    }
    if (days > 7) {
      add('Clothing', 'Laundry bag');
    }
  }

  void addShoes() {
    if (weather == 'Sunny') {
      add('Shoes', 'Sandals');
    }
    else if (weather == 'Cold') {
      add('Shoes', 'Warm boots');
    }
    else {
      add('Shoes', 'Waterproof shoes');
    }
    if (type == 'Business') {
      add('Shoes', 'Formal shoes');
    }
    else if (type == 'Adventure') {
      add('Shoes', 'Hiking boots');
    }
    else {
      add('Shoes', 'Comfortable walking shoes');
    }
  }

  void addToiletries() {
    add('Toiletries', 'Toothbrush ($travelers)');
    add('Toiletries', 'Toothpaste');
    add('Toiletries', 'Shampoo');
    add('Toiletries', 'Deodorant');
    if (weather == 'Sunny') {
      add('Toiletries', 'Sunscreen');
      add('Toiletries', 'After-sun lotion');
    }
    else if (weather == 'Cold') {
      add('Toiletries', 'Moisturizer');
      add('Toiletries', 'Lip balm');
    }
    else {
      add('Toiletries', 'Hand sanitizer');
      add('Toiletries', 'Small travel towel');
    }
    if (type == 'Adventure') {
      add('Toiletries', 'Insect repellent');
    }
  }

  void addDocuments() {
    add('Travel Documents', 'Passports ($travelers)');
    add('Travel Documents', 'Tickets / boarding passes');
    add('Travel Documents', 'Hotel booking');
    add('Travel Documents', 'Travel insurance');
    add('Travel Documents', 'Cash and bank cards');
    if (type == 'Business') {
      add('Travel Documents', 'Business cards');
      add('Travel Documents', 'Meeting documents');
    }
    else if (type == 'Adventure') {
      add('Travel Documents', 'Activity reservations');
      add('Travel Documents', 'Emergency contacts');
    }
    else {
      add('Travel Documents', 'Travel guide or map');
    }
  }

  void addElectronics() {
    add('Electronics', 'Phone');
    add('Electronics', 'Phone chargers ($travelers)');
    add('Electronics', 'Power adapter');
    add('Electronics', 'Headphones');
    add('Electronics', 'Power bank');
    if (type == 'Business') {
      add('Electronics', 'Laptop and charger');
    }
    else if (type == 'Adventure') {
      add('Electronics', 'Flashlight');
    }
    else {
      add('Electronics', 'Camera');
    }
    if (weather == 'Rainy') {
      add('Electronics', 'Waterproof phone pouch');
    }
  }

  void addAccessories() {
    if (weather == 'Sunny') {
      add('Accessories', 'Sunglasses');
      add('Accessories', 'Sun hat');
    }
    else if (weather == 'Cold') {
      add('Accessories', 'Scarf');
      add('Accessories', 'Gloves');
      add('Accessories', 'Wool hat');
    }
    else {
      add('Accessories', 'Umbrella');
      add('Accessories', 'Waterproof bag cover');
    }
    if (type == 'Business') {
      add('Accessories', 'Briefcase');
      add('Accessories', 'Notebook and pen');
    }
    else if (type == 'Adventure') {
      add('Accessories', 'Backpack');
      add('Accessories', 'Water bottle');
      add('Accessories', 'First aid kit');
    }
    else {
      add('Accessories', 'Day bag');
      add('Accessories', 'Travel pillow');
    }
  }

  int totalCount() => items.length;

  int packedCount() {
    int count = 0;
    for (int i = 0; i < items.length; i++) {
      if (items[i].packed) {
        count++;
      }
    }
    return count;
  }

  int remainingCount() => totalCount() - packedCount();

  double fraction() => packedCount() / totalCount();

  String percentage() => (fraction() * 100).toStringAsFixed(0);

  String summaryLine() {
    return '$days days  |  $weather  |  $type  |  $travelers traveler(s)';
  }
}