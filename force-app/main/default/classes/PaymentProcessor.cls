/**
 * PaymentProcessor - Abstract Base Class
 * 
 * This abstract class defines the contract for all payment processors
 * while hiding the complex implementation details of each payment method.
 * 
 * ABSTRACTION PRINCIPLES:
 * 1. Defines WHAT operations are available (abstract methods)
 * 2. Hides HOW each payment method implements these operations
 * 3. Provides common functionality (concrete methods)
 * 4. Forces subclasses to implement required behavior
 // 'abstract' — this class CANNOT be instantiated.
 //  You CANNOT write: new PaymentProcessor() — compile error.
 //  You CAN write: new CreditCardProcessor() (which extends PaymentProcessor).
 // 'virtual' is implied — abstract classes are always extendable.

 */
public abstract class PaymentProcessor {
    
    // ═══════════════════════════════════════════════════════
    // PROTECTED INSTANCE VARIABLES
    // ═══════════════════════════════════════════════════════
    
    // Protected: Accessible in this class and all subclasses
    protected Decimal amount;
    protected String currencyCode;
    protected String transactionId;
    protected String status;
    
    // ═══════════════════════════════════════════════════════
    // CONSTRUCTOR
    // ═══════════════════════════════════════════════════════
    
    /**
     * Constructor for PaymentProcessor
     * 
     * WHY PUBLIC:
     * - Subclasses need to call this constructor using super()
     * - Initializes common properties for all payment processors
     * 
     * @param amount The payment amount to process
     * @param currency The currency code (e.g., 'USD', 'EUR')
     */
    public PaymentProcessor(Decimal amount, String currencyCode) {
        this.amount = amount;
        this.currencyCode = currencyCode;
        // Generate unique transaction ID Uses current timestamp to ensure uniqueness 
        this.transactionId = 'TXN-' + String.valueOf(System.currentTimeMillis());
        this.status = 'Pending';
        System.debug('PaymentProcessor initialized: ' + this.transactionId);
    }
    
    // ═══════════════════════════════════════════════════════
    // ABSTRACT METHODS (Must be implemented by subclasses)
    // ═══════════════════════════════════════════════════════
    // 'abstract' — NO METHOD BODY (no curly braces, just a semicolon).
    // Every concrete subclass MUST override this or it gets a compile error.
    // Think of it as a PROMISE: 'Every Payment Processor will know how to process its payments.'

    /**
     * Process Payment - ABSTRACT METHOD
     * 
     * WHY ABSTRACT:
     * - Each payment method (credit card, PayPal, etc.) processes differently
     * - We define WHAT needs to be done, not HOW
     * - Forces all subclasses to provide their own implementation
     * 
     * ABSTRACTION BENEFIT:
     * - Client code can call processPayment() without knowing the specific implementation
     * - Each payment processor handles the complexity internally
     * 
     * @return Boolean - true if payment successful, false otherwise
     */
    public abstract Boolean processPayment();
    
    /**
     * Validate Payment - ABSTRACT METHOD
     * 
     * WHY ABSTRACT:
     * - Each payment method has different validation rules
     * - Credit cards validate card numbers, PayPal validates email, etc.
     * - Subclasses must implement their specific validation logic
     * 
     * @return Boolean - true if payment details are valid, false otherwise
     */
    public abstract Boolean validatePayment();
    
    /**
     * Refund Payment - ABSTRACT METHOD
     * 
     * WHY ABSTRACT:
     * - Refund process differs for each payment method
     * - Credit cards reverse charges, PayPal transfers money back, etc.
     * - Each subclass implements its own refund mechanism
     * 
     * @return Boolean - true if refund successful, false otherwise
     */
    public abstract Boolean refundPayment();
    
    // ═══════════════════════════════════════════════════════
    // CONCRETE METHODS (Shared implementation)
    // ═══════════════════════════════════════════════════════
    
    /**
     * Log Transaction - CONCRETE METHOD
     * 
     * // ── CONCRETE METHOD — Inherited by all subclasses ─────────────────────
       // NOT abstract — has a body. Subclasses get this for free.
       // 'virtual' — subclasses CAN override if they need custom logging.

     * 
     * ABSTRACTION BENEFIT:
     * - Hides logging complexity from client code
     * - Centralizes logging logic in one place
     * 
     * @param status The transaction status to log
     */
    public virtual void logTransaction(String status) {
        // Update the instance variable with new status
        // This keeps track of the current transaction state
        this.status = status;
        
        // Log transaction details to debug log
        // Includes all relevant information for troubleshooting
        System.debug('=== Transaction Log ===');
        System.debug('Transaction ID: ' + this.transactionId);
        System.debug('Amount: ' + this.amount + ' ' + this.currencyCode);
        System.debug('Status: ' + status);
        System.debug('Timestamp: ' + System.now());
        System.debug('=======================');
        
        // In a real implementation, this would also:
        // - Insert a log record into a custom object
        // - Send to external logging service
        // - Trigger notifications if needed
    }
    
    /**
     * Get Transaction ID - CONCRETE METHOD
     * 
     * WHY CONCRETE:
     * - All payment processors return transaction ID the same way
     * - Simple getter method doesn't need customization
     * 
     * @return String - The unique transaction identifier
     */
    public String getTransactionId() {
        // Return the transaction ID stored in instance variable
        // This ID was generated in the constructor
        return this.transactionId;
    }
    
    /**
     * Get Formatted Amount - CONCRETE METHOD
     * 
     * WHY CONCRETE:
     * - All payment processors format amounts the same way
     * - Provides consistent formatting across all payment methods
     * 
     * ABSTRACTION BENEFIT:
     * - Hides formatting complexity from client code
     * - Ensures consistent display format
     * 
     * @return String - Formatted amount with currency symbol
     */
    public String getFormattedAmount() {
        // Format the amount with currency code
        // Example: "USD 100.00" or "EUR 50.00"
        return this.currencyCode + ' ' + this.amount.setScale(2);
    }
    
    /**
     * Get Status - CONCRETE METHOD
     * 
     * @return String - Current transaction status
     */
    public String getStatus() {
        // Return the current status
        // Status is updated by logTransaction() method
        return this.status;
    }
}
