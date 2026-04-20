// ─── THE PROBLEM ────────────────────────────────────────────────────────
// You have a private helper method that performs complex logic.
// You want to test it directly, but it's private.
// Making it public just for tests breaks encapsulation.
// SOLUTION: @TestVisible annotation.

public class OrderProcessor {

    // '@TestVisible' makes this method accessible to test classes (@IsTest).
    // For all OTHER code (non-test), it is still treated as private.
    // This is the best of both worlds: encapsulated in prod, testable in tests.
    @TestVisible
    private Decimal calculateDiscount(Decimal orderAmount, String customerTier) {
        // Complex discount logic that we absolutely must test.
        if (customerTier == 'Gold' && orderAmount > 1000) {
            return orderAmount * 0.15;    // 15% discount
        } else if (customerTier == 'Silver' && orderAmount > 500) {
            return orderAmount * 0.10;    // 10% discount
        } else {
            return orderAmount * 0.05;    // 5% default
        }
    }

    public Decimal processOrder(Decimal amount, String tier) {
        Decimal discount = calculateDiscount(amount, tier);
        return amount - discount;
    }
}
