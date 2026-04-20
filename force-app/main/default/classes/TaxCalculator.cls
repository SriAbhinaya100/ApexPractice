// ─── METHOD OVERLOADING (Compile-Time Polymorphism) ─────────────────────
// The SAME method name 'calculateTax' has THREE different versions.
// Apex picks the right one based on the arguments you pass.
// This decision is made at COMPILE time — hence 'compile-time polymorphism'.

public class TaxCalculator {

    // VERSION 1: Takes only an amount — uses default US tax rate.
    // Called when: calculateTax(1000)
    public Decimal calculateTax(Decimal amount) {
        // Default rate: 8.5%
        // 'return' sends the computed value back to the caller.
        return amount * 0.085;
    }

    // VERSION 2: Takes amount AND a custom rate.
    // Called when: calculateTax(1000, 0.10)
    // Apex distinguishes this from VERSION 1 because it has TWO parameters.
    public Decimal calculateTax(Decimal amount, Decimal rate) {
        // 'rate' here is the caller's custom rate.
        return amount * rate;
    }

    // VERSION 3: Takes amount, rate, AND a state code.
    // Called when: calculateTax(1000, 0.10, 'CA')
    public Decimal calculateTax(Decimal amount, Decimal rate, String stateCode) {
        // Apply an additional state surcharge for California.
        Decimal stateSurcharge = (stateCode == 'CA') ? 0.005 : 0;
        return amount * (rate + stateSurcharge);
    }
}
/*
// ─── CALLING OVERLOADED METHODS ──────────────────────────────────────────
TaxCalculator calc = new TaxCalculator();

// Apex looks at number and type of arguments to decide WHICH method to call.
Decimal tax1 = calc.calculateTax(1000);              // → VERSION 1: 85.00
Decimal tax2 = calc.calculateTax(1000, 0.10);        // → VERSION 2: 100.00
Decimal tax3 = calc.calculateTax(1000, 0.10, 'CA'); // → VERSION 3: 105.00
*/