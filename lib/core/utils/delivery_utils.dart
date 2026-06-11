enum GstMode { self, foodeez }

const double gstRate = 0.05;
const double pgRate = 0.02;

class DeliverySplit {
  const DeliverySplit({
    required this.totalFee,
    required this.customerPays,
    required this.restaurantPays,
    required this.customerPct,
    required this.restaurantPct,
    required this.slabLabel,
    required this.slabDesc,
  });

  final double totalFee;
  final int customerPays;
  final int restaurantPays;
  final int customerPct;
  final int restaurantPct;
  final String slabLabel;
  final String slabDesc;
}

DeliverySplit calcDeliverySplit(double orderValue, double deliveryFee) {
  late final int customerPct;
  late final int restaurantPct;
  late final String slabLabel;
  late final String slabDesc;

  if (orderValue < 200) {
    customerPct = 100;
    restaurantPct = 0;
    slabLabel = 'Below Rs.199';
    slabDesc = 'Customer pays full delivery fee';
  } else if (orderValue <= 349) {
    customerPct = 75;
    restaurantPct = 25;
    slabLabel = 'Rs.200 – Rs.349';
    slabDesc = 'Customer 75%  ·  Restaurant 25%';
  } else if (orderValue <= 499) {
    customerPct = 25;
    restaurantPct = 75;
    slabLabel = 'Rs.350 – Rs.499';
    slabDesc = 'Customer 25%  ·  Restaurant 75%';
  } else {
    customerPct = 0;
    restaurantPct = 100;
    slabLabel = 'Rs.500 and above';
    slabDesc = 'Restaurant pays full delivery fee';
  }

  return DeliverySplit(
    totalFee: deliveryFee,
    customerPays: ((customerPct / 100) * deliveryFee).round(),
    restaurantPays: ((restaurantPct / 100) * deliveryFee).round(),
    customerPct: customerPct,
    restaurantPct: restaurantPct,
    slabLabel: slabLabel,
    slabDesc: slabDesc,
  );
}

class GstCalc {
  const GstCalc({
    required this.gstAmount,
    required this.modeLabel,
    required this.modeDesc,
    required this.deductedFromPayout,
  });

  final int gstAmount;
  final String modeLabel;
  final String modeDesc;
  final bool deductedFromPayout;
}

GstCalc calcGst(double subtotal, GstMode mode) {
  final gstAmount = (subtotal * gstRate).round();
  return GstCalc(
    gstAmount: gstAmount,
    modeLabel: mode == GstMode.self ? 'Self-filed GST' : 'FooDeeZ-managed GST',
    modeDesc: mode == GstMode.self
        ? 'You collect & remit GST to govt. Settled to you in full.'
        : 'FooDeeZ holds & remits GST on your behalf. Deducted from payout.',
    deductedFromPayout: mode == GstMode.foodeez,
  );
}

int calcPgCharge(double orderTotal) => (orderTotal * pgRate).round();

int calcPackingFee(double packingFeePerOrder, int itemCount) =>
    (packingFeePerOrder * (itemCount / 2).ceil().clamp(1, 999)).round();

class BillBreakdown {
  const BillBreakdown({
    required this.subtotal,
    required this.packingFee,
    required this.deliveryFeeCustomer,
    required this.gstAmount,
    required this.discount,
    required this.customerTotal,
    required this.restaurantSubtotal,
    required this.gstSettledToRestaurant,
    required this.gstHeldByFoodeez,
    required this.deliveryRestaurantShare,
    required this.packingFeeEarned,
    required this.pgCharge,
    required this.netRestaurantPayout,
    required this.deliverySplit,
    required this.gstCalc,
  });

  final double subtotal;
  final int packingFee;
  final int deliveryFeeCustomer;
  final int gstAmount;
  final double discount;
  final double customerTotal;
  final double restaurantSubtotal;
  final int gstSettledToRestaurant;
  final int gstHeldByFoodeez;
  final int deliveryRestaurantShare;
  final int packingFeeEarned;
  final int pgCharge;
  final double netRestaurantPayout;
  final DeliverySplit deliverySplit;
  final GstCalc gstCalc;
}

BillBreakdown calcFullBill(
  double subtotal,
  double deliveryFee,
  double discount,
  double packingFeeConfig,
  int itemCount,
  GstMode gstMode,
) {
  final deliverySplit = calcDeliverySplit(subtotal, deliveryFee);
  final gstCalc = calcGst(subtotal, gstMode);
  final packingFee = calcPackingFee(packingFeeConfig, itemCount);
  final customerTotal = subtotal +
      deliverySplit.customerPays +
      gstCalc.gstAmount +
      packingFee -
      discount;
  final pgCharge = calcPgCharge(
    subtotal + deliverySplit.customerPays + gstCalc.gstAmount + packingFee - discount,
  );

  final gstSettledToRestaurant =
      gstMode == GstMode.self ? gstCalc.gstAmount : 0;
  final gstHeldByFoodeez =
      gstMode == GstMode.foodeez ? gstCalc.gstAmount : 0;

  final netRestaurantPayout = subtotal +
      packingFee +
      gstSettledToRestaurant -
      deliverySplit.restaurantPays -
      pgCharge;

  return BillBreakdown(
    subtotal: subtotal,
    packingFee: packingFee,
    deliveryFeeCustomer: deliverySplit.customerPays,
    gstAmount: gstCalc.gstAmount,
    discount: discount,
    customerTotal: customerTotal,
    restaurantSubtotal: subtotal,
    gstSettledToRestaurant: gstSettledToRestaurant,
    gstHeldByFoodeez: gstHeldByFoodeez,
    deliveryRestaurantShare: deliverySplit.restaurantPays,
    packingFeeEarned: packingFee,
    pgCharge: pgCharge,
    netRestaurantPayout: netRestaurantPayout,
    deliverySplit: deliverySplit,
    gstCalc: gstCalc,
  );
}
