/**
 * Demonstrates abstraction with payment processing
 * 
 * KEY ABSTRACTION BENEFITS:
 * 1. Client code doesn't know HOW payments are processed
 * 2. Can work with any PaymentProcessor implementation
 * 3. Complex processing logic is hidden
 * 4. Easy to add new payment methods without changing client code
 */
public class AbstractionDemo {
    
    /**
     * Process payment using abstraction
     * 
     * ABSTRACTION IN ACTION:
     * - This method accepts PaymentProcessor (abstract class)
     * - Works with ANY concrete implementation
     * - Doesn't need to know processing details
     * 
     * @param processor Any payment processor implementation
     */
    public static void processPayment(PaymentProcessor processor) {
        // Log which processor we're using
        // We don't know the specific type, just that it's a PaymentProcessor
        System.debug('Processing payment with transaction ID: ' + processor.getTransactionId());
        
        // Call processPayment() - abstract method
        // The actual implementation depends on the concrete class
        // We don't need to know HOW it processes, just that it does
        Boolean success = processor.processPayment();
        
        // Check result
        if (success) {
            System.debug('Payment successful!');
            System.debug('Amount: ' + processor.getFormattedAmount());
            System.debug('Status: ' + processor.getStatus());
        } else {
            System.debug('Payment failed!');
            System.debug('Status: ' + processor.getStatus());
        }
    }
    
    /**
     * Demonstrate abstraction
     */
    public static void demonstrateAbstraction() {
        System.debug('=== Abstraction Demo ===\n');
        
        // Create credit card processor
        // We know it's a CreditCardProcessor, but we can treat it as PaymentProcessor
        PaymentProcessor creditCard = new CreditCardProcessor(
            100.00,                    // amount
            'USD',                     // currency
            '4111111111111111',        // card number
            'John Doe',                // cardholder name
            '12/25',                   // expiry date
            '123'                      // CVV
        );
        
        // Process payment using abstraction
        // processPayment() doesn't know it's a credit card
        // It just knows it's a PaymentProcessor
        processPayment(creditCard);
        
        // ABSTRACTION BENEFIT:
        // If we add a new payment method (e.g., PayPalProcessor),
        // processPayment() will work without any changes!
        
        System.debug('\n=== Abstraction Benefits ===');
        System.debug('1. Client code is simple and clean');
        System.debug('2. Processing complexity is hidden');
        System.debug('3. Easy to add new payment methods');
        System.debug('4. Consistent interface for all processors');
    }
}