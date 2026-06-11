class OrderItem {
  const OrderItem({
    required this.name,
    required this.qty,
    required this.price,
    this.veg = false,
  });

  final String name;
  final int qty;
  final int price;
  final bool veg;
}

class DemoOrder {
  const DemoOrder({
    required this.id,
    required this.customer,
    required this.phone,
    required this.items,
    required this.total,
    required this.status,
    required this.time,
    required this.address,
  });

  final String id;
  final String customer;
  final String phone;
  final List<OrderItem> items;
  final int total;
  final String status;
  final String time;
  final String address;
}

const restaurantName = 'Biryani House';
const restaurantLocation = 'Kukatpally, Hyderabad';

const demoOrders = [
  DemoOrder(
    id: 'FDZ10421',
    customer: 'Rahul Kumar',
    phone: '9876543210',
    items: [
      OrderItem(name: 'Chicken Biryani Full', qty: 2, price: 320),
      OrderItem(name: 'Butter Naan', qty: 2, price: 60),
    ],
    total: 720,
    status: 'new',
    time: '5 min ago',
    address: 'Flat 302, Sunrise Apts, KPHB',
  ),
  DemoOrder(
    id: 'FDZ10419',
    customer: 'Priya Sharma',
    phone: '9876543211',
    items: [
      OrderItem(name: 'Paneer Tikka', qty: 1, price: 220),
      OrderItem(name: 'Dal Makhani', qty: 1, price: 200),
    ],
    total: 480,
    status: 'preparing',
    time: '12 min ago',
    address: 'Plot 45, Madhapur, Hyd',
  ),
  DemoOrder(
    id: 'FDZ10417',
    customer: 'Arjun Reddy',
    phone: '9876543212',
    items: [OrderItem(name: 'Mutton Dum Biryani', qty: 1, price: 440)],
    total: 440,
    status: 'ready',
    time: '18 min ago',
    address: 'Kondapur Main Road',
  ),
  DemoOrder(
    id: 'FDZ10412',
    customer: 'Sneha Patel',
    phone: '9876543213',
    items: [
      OrderItem(name: 'Chicken Tikka Masala', qty: 1, price: 310),
      OrderItem(name: 'Garlic Naan', qty: 2, price: 70),
    ],
    total: 450,
    status: 'delivered',
    time: '35 min ago',
    address: 'Gachibowli, Hyd',
  ),
  DemoOrder(
    id: 'FDZ10408',
    customer: 'Vikram Singh',
    phone: '9876543214',
    items: [OrderItem(name: 'Veg Biryani', qty: 2, price: 220)],
    total: 440,
    status: 'delivered',
    time: '1 hr ago',
    address: 'Jubilee Hills, Hyd',
  ),
  DemoOrder(
    id: 'FDZ10401',
    customer: 'Meera Nair',
    phone: '9876543215',
    items: [OrderItem(name: 'Dal Makhani', qty: 1, price: 200)],
    total: 200,
    status: 'cancelled',
    time: '2 hrs ago',
    address: 'Banjara Hills',
  ),
];

class MenuItemData {
  MenuItemData({
    required this.id,
    required this.category,
    required this.name,
    required this.price,
    required this.veg,
    required this.available,
    required this.orders,
    required this.rating,
    required this.image,
  });

  final String id;
  final String category;
  final String name;
  final int price;
  final bool veg;
  bool available;
  final int orders;
  final String rating;
  final String image;
}

final demoMenuItems = [
  MenuItemData(
    id: '1',
    category: 'Biryani',
    name: 'Special Chicken Biryani Full',
    price: 320,
    veg: false,
    available: true,
    orders: 245,
    rating: '4.8',
    image: 'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?w=300',
  ),
  MenuItemData(
    id: '2',
    category: 'Biryani',
    name: 'Mutton Dum Biryani',
    price: 440,
    veg: false,
    available: true,
    orders: 189,
    rating: '4.9',
    image: 'https://images.unsplash.com/photo-1633945274405-b6c8069047b0?w=300',
  ),
  MenuItemData(
    id: '3',
    category: 'Biryani',
    name: 'Veg Dum Biryani',
    price: 220,
    veg: true,
    available: true,
    orders: 92,
    rating: '4.3',
    image: 'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?w=300',
  ),
  MenuItemData(
    id: '4',
    category: 'Starters',
    name: 'Chicken 65',
    price: 180,
    veg: false,
    available: true,
    orders: 312,
    rating: '4.7',
    image: 'https://images.unsplash.com/photo-1567188040759-fb8a883dc6d8?w=300',
  ),
  MenuItemData(
    id: '5',
    category: 'Starters',
    name: 'Paneer Tikka',
    price: 220,
    veg: true,
    available: false,
    orders: 78,
    rating: '4.4',
    image: 'https://images.unsplash.com/photo-1567188040759-fb8a883dc6d8?w=300',
  ),
  MenuItemData(
    id: '6',
    category: 'Main Course',
    name: 'Chicken Tikka Masala',
    price: 310,
    veg: false,
    available: true,
    orders: 198,
    rating: '4.7',
    image: 'https://images.unsplash.com/photo-1631452180519-c014fe946bc7?w=300',
  ),
  MenuItemData(
    id: '7',
    category: 'Main Course',
    name: 'Dal Makhani',
    price: 200,
    veg: true,
    available: true,
    orders: 156,
    rating: '4.5',
    image: 'https://images.unsplash.com/photo-1631452180519-c014fe946bc7?w=300',
  ),
  MenuItemData(
    id: '8',
    category: 'Bread',
    name: 'Butter Naan (2 pcs)',
    price: 60,
    veg: true,
    available: true,
    orders: 420,
    rating: '4.4',
    image: 'https://images.unsplash.com/photo-1601050690597-df056fb4ce78?w=300',
  ),
];

const orderStatusConfig = {
  'new': (label: 'New', color: 0xFF3B82F6),
  'preparing': (label: 'Preparing', color: 0xFFF5A623),
  'ready': (label: 'Ready', color: 0xFF27AE60),
  'delivered': (label: 'Delivered', color: 0xFF27AE60),
  'cancelled': (label: 'Cancelled', color: 0xFFE74C3C),
};

class SettlementRecord {
  const SettlementRecord({
    required this.id,
    required this.date,
    required this.orders,
    required this.grossRevenue,
    required this.subFee,
    required this.netPayout,
    required this.tier,
    required this.time,
  });

  final String id;
  final String date;
  final int orders;
  final int grossRevenue;
  final int subFee;
  final int netPayout;
  final String tier;
  final String time;
}

const demoSettlements = [
  SettlementRecord(
    id: 'S001',
    date: 'Jun 10, 2026',
    orders: 24,
    grossRevenue: 8460,
    subFee: 329,
    netPayout: 8131,
    tier: 'Tier 3',
    time: '06:00 AM',
  ),
  SettlementRecord(
    id: 'S002',
    date: 'Jun 9, 2026',
    orders: 31,
    grossRevenue: 10890,
    subFee: 429,
    netPayout: 10461,
    tier: 'Tier 4',
    time: '06:00 AM',
  ),
  SettlementRecord(
    id: 'S003',
    date: 'Jun 8, 2026',
    orders: 22,
    grossRevenue: 7700,
    subFee: 329,
    netPayout: 7371,
    tier: 'Tier 3',
    time: '06:00 AM',
  ),
];

class ReviewData {
  const ReviewData({
    required this.name,
    required this.rating,
    required this.comment,
    required this.date,
  });

  final String name;
  final double rating;
  final String comment;
  final String date;
}

const demoReviews = [
  ReviewData(
    name: 'Rahul K.',
    rating: 5,
    comment: 'Best biryani in Kukatpally! Always fresh and on time.',
    date: 'Jun 9, 2026',
  ),
  ReviewData(
    name: 'Priya S.',
    rating: 4.5,
    comment: 'Great taste, packaging could be better.',
    date: 'Jun 8, 2026',
  ),
  ReviewData(
    name: 'Arjun R.',
    rating: 5,
    comment: 'Mutton biryani is outstanding. Highly recommend!',
    date: 'Jun 7, 2026',
  ),
];
