class SubscriptionTier {
  const SubscriptionTier({
    required this.min,
    required this.max,
    required this.fee,
    required this.label,
    required this.signal,
  });

  final int min;
  final int max;
  final int fee;
  final String label;
  final String signal;
}

const List<SubscriptionTier> subscriptionTiers = [
  SubscriptionTier(min: 0, max: 9, fee: 129, label: 'Tier 1', signal: 'Entry / Trial'),
  SubscriptionTier(min: 10, max: 19, fee: 229, label: 'Tier 2', signal: 'Early Growth'),
  SubscriptionTier(min: 20, max: 29, fee: 329, label: 'Tier 3', signal: 'Momentum'),
  SubscriptionTier(min: 30, max: 39, fee: 429, label: 'Tier 4', signal: 'Scaling'),
  SubscriptionTier(min: 40, max: 49, fee: 529, label: 'Tier 5', signal: 'High Volume'),
  SubscriptionTier(min: 50, max: 59, fee: 629, label: 'Tier 6', signal: 'Strong'),
  SubscriptionTier(min: 60, max: 69, fee: 729, label: 'Tier 7', signal: 'Power'),
  SubscriptionTier(min: 70, max: 79, fee: 829, label: 'Tier 8', signal: 'Elite'),
  SubscriptionTier(min: 80, max: 89, fee: 929, label: 'Tier 9', signal: 'Hyper'),
  SubscriptionTier(min: 90, max: 999, fee: 999, label: 'Tier 10', signal: 'Capped Max!'),
];

SubscriptionTier getTier(int orders) {
  return subscriptionTiers.firstWhere(
    (t) => orders >= t.min && orders <= t.max,
    orElse: () => subscriptionTiers.first,
  );
}
