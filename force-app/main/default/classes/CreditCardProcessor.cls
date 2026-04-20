/**
 * CreditCardProcessor - Concrete Implementation
 * 
 * PURPOSE:
 * Implements the abstract PaymentProcessor for credit card payments
 * Provides specific implementation for credit card processing
 * 
 * ABSTRACTION IN ACTION:
 * - Inherits abstract contract from PaymentProcessor
 * - Implements HOW credit card payments are processed
 * - Hides credit card processing complexity from client code
 */
public class CreditCardProcessor extends PaymentProcessor {
    
    // ═══════════════════════════════════════════════════════
    // ADDITIONAL INSTANCE VARIABLES (Credit Card Specific)
    // ═══════════════════════════════════════════════════════
    
    // Private: Only accessible within this class
    // Stores credit card number (should be encrypted in production)
    private String cardNumber;
    
    // Private: Stores cardholder name
    private String cardHolderName;
    
    // Private: Stores card expiry date (MM/YY format)
    private String expiryDate;
    
    // Private: Stores card verification value (3-4 digits)
    private String cvv;
    
    // ═══════════════════════════════════════════════════════
    // CONSTRUCTOR
    // ═══════════════════════════════════════════════════════
    
    /**
     * Constructor for CreditCardProcessor
     * 
     * WHY CALL SUPER:
     * - Must initialize parent class (PaymentProcessor) first
     * - Parent constructor sets up common properties (amount, currency, etc.)
     * - Then we set credit card specific properties
     * 
     * @param amount Payment amount
     * @param currency Currency code
     * @param cardNumber Credit card number
     * @param cardHolderName Name on card
     * @param expiryDate Card expiry date
     * @param cvv Card verification value
     */
    public CreditCardProcessor(Decimal amount, String currencyCode, String cardNumber, 
                               String cardHolderName, String expiryDate, String cvv) {
        // STEP 1: Call parent constructor
        // MUST be first statement in constructor
        // Initializes: amount, currency, transactionId, status
        super(amount, currencyCode);
        
        // STEP 2: Initialize credit card specific properties
        // Store card number (in production, this should be tokenized/encrypted)
        this.cardNumber = cardNumber;
        
        // Store cardholder name
        this.cardHolderName = cardHolderName;
        
        // Store expiry date
        this.expiryDate = expiryDate;
        
        // Store CVV (in production, never store CVV)
        this.cvv = cvv;
        
        // Log creation for debugging
        System.debug('CreditCardProcessor created for: ' + cardHolderName);
    }
    
    // ═══════════════════════════════════════════════════════
    // IMPLEMENT ABSTRACT METHODS
    // ═══════════════════════════════════════════════════════
    
    /**
     * Validate Payment - IMPLEMENTATION
     * 
     * ABSTRACTION:
     * - Parent class defines WHAT to validate (abstract method)
     * - This class defines HOW to validate credit cards
     * - Client code doesn't need to know validation details
     * 
     * CREDIT CARD VALIDATION RULES:
     * 1. Card number must be 13-19 digits
     * 2. Expiry date must be in future
     * 3. CVV must be 3-4 digits
     * 4. Cardholder name must not be blank
     * 
     * @return Boolean - true if all validations pass
     */
    public override Boolean validatePayment() {
        // Log validation start
        System.debug('Validating credit card payment...');
        
        // VALIDATION 1: Check card number length
        // Credit cards are typically 13-19 digits
        if (String.isBlank(this.cardNumber) || 
            this.cardNumber.length() < 13 || 
            this.cardNumber.length() > 19) {
            // Log validation failure
            System.debug('Validation failed: Invalid card number length');
            // Return false to indicate validation failure
            return false;
        }
        
        // VALIDATION 2: Check if card number contains only digits
        // Remove spaces and dashes for validation
        String cleanCardNumber = this.cardNumber.replaceAll('[^0-9]', '');
        if (cleanCardNumber.length() != this.cardNumber.replaceAll('\\s|-', '').length()) {
            System.debug('Validation failed: Card number contains invalid characters');
            return false;
        }
        
        // VALIDATION 3: Check cardholder name
        // Name must not be blank
        if (String.isBlank(this.cardHolderName)) {
            System.debug('Validation failed: Cardholder name is required');
            return false;
        }
        
        // VALIDATION 4: Check expiry date format (MM/YY)
        // Must contain exactly one slash
        if (String.isBlank(this.expiryDate) || !this.expiryDate.contains('/')) {
            System.debug('Validation failed: Invalid expiry date format');
            return false;
        }
        
        // VALIDATION 5: Check if card is expired
        // Parse expiry date and compare with current date
        List<String> dateParts = this.expiryDate.split('/');
        if (dateParts.size() != 2) {
            System.debug('Validation failed: Invalid expiry date format');
            return false;
        }
        
        // Extract month and year from expiry date
        Integer expiryMonth = Integer.valueOf(dateParts[0]);
        Integer expiryYear = Integer.valueOf('20' + dateParts[1]); // Assume 20XX
        
        // Get current date
        Date today = Date.today();
        Integer currentMonth = today.month();
        Integer currentYear = today.year();
        
        // Check if card is expired
        // Card is expired if: year < current year OR (year == current year AND month < current month)
        if (expiryYear < currentYear || 
            (expiryYear == currentYear && expiryMonth < currentMonth)) {
            System.debug('Validation failed: Card is expired');
            return false;
        }
        
        // VALIDATION 6: Check CVV length
        // CVV must be 3 or 4 digits
        if (String.isBlank(this.cvv) || 
            (this.cvv.length() != 3 && this.cvv.length() != 4)) {
            System.debug('Validation failed: Invalid CVV length');
            return false;
        }
        
        // All validations passed
        System.debug('Credit card validation successful');
        return true;
    }
    
    /**
     * Process Payment - IMPLEMENTATION
     * 
     * ABSTRACTION:
     * - Parent class defines WHAT to process (abstract method)
     * - This class defines HOW to process credit card payments
     * - Hides complex credit card processing from client code
     * 
     * CREDIT CARD PROCESSING STEPS:
     * 1. Validate payment details
     * 2. Connect to payment gateway
     * 3. Authorize payment
     * 4. Capture payment
     * 5. Log transaction
     * 
     * @return Boolean - true if payment successful
     */
    public override Boolean processPayment() {
        // Log processing start
        System.debug('Processing credit card payment...');
        
        // STEP 1: Validate payment before processing
        // Call the validatePayment() method we implemented above
        if (!this.validatePayment()) {
            // Validation failed - log and return false
            this.logTransaction('VALIDATION_FAILED');
            System.debug('Payment processing aborted: Validation failed');
            return false;
        }
        
        // STEP 2: Connect to payment gateway
        // In production, this would make an HTTP callout to payment gateway API
        System.debug('Connecting to payment gateway...');
        // Simulated connection (in real code, use HttpRequest/HttpResponse)
        Boolean connected = true; // Simulated success
        
        if (!connected) {
            // Connection failed - log and return false
            this.logTransaction('CONNECTION_FAILED');
            System.debug('Payment processing failed: Could not connect to gateway');
            return false;
        }
        
        // STEP 3: Authorize payment
        // Payment gateway checks if card has sufficient funds
        System.debug('Authorizing payment of ' + this.getFormattedAmount());
        // Simulated authorization (in real code, parse gateway response)
        Boolean authorized = true; // Simulated success
        
        if (!authorized) {
            // Authorization failed - log and return false
            this.logTransaction('AUTHORIZATION_FAILED');
            System.debug('Payment processing failed: Authorization declined');
            return false;
        }
        
        // STEP 4: Capture payment
        // Actually charge the card (move funds from customer to merchant)
        System.debug('Capturing payment...');
        // Simulated capture (in real code, make capture API call)
        Boolean captured = true; // Simulated success
        
        if (!captured) {
            // Capture failed - log and return false
            this.logTransaction('CAPTURE_FAILED');
            System.debug('Payment processing failed: Capture failed');
            return false;
        }
        
        // STEP 5: Log successful transaction
        // Update status to SUCCESS
        this.logTransaction('SUCCESS');
        
        // Log success message
        System.debug('Credit card payment processed successfully');
        System.debug('Transaction ID: ' + this.getTransactionId());
        
        // Return true to indicate success
        return true;
    }
    
    /**
     * Refund Payment - IMPLEMENTATION
     * 
     * ABSTRACTION:
     * - Parent class defines WHAT to refund (abstract method)
     * - This class defines HOW to refund credit card payments
     * - Hides refund complexity from client code
     * 
     * CREDIT CARD REFUND STEPS:
     * 1. Verify transaction exists
     * 2. Connect to payment gateway
     * 3. Initiate refund
     * 4. Log refund transaction
     * 
     * @return Boolean - true if refund successful
     */
    public override Boolean refundPayment() {
        // Log refund start
        System.debug('Refunding credit card payment...');
        System.debug('Transaction ID: ' + this.getTransactionId());
        
        // STEP 1: Verify transaction exists and is eligible for refund
        // Check if status is SUCCESS (can only refund successful payments)
        if (this.status != 'SUCCESS') {
            System.debug('Refund failed: Transaction not in SUCCESS status');
            return false;
        }
        
        // STEP 2: Connect to payment gateway
        System.debug('Connecting to payment gateway for refund...');
        // Simulated connection
        Boolean connected = true;
        
        if (!connected) {
            System.debug('Refund failed: Could not connect to gateway');
            return false;
        }
        
        // STEP 3: Initiate refund through payment gateway
        System.debug('Initiating refund of ' + this.getFormattedAmount());
        // In production, make API call to payment gateway
        // Simulated refund
        Boolean refunded = true;
        
        if (!refunded) {
            System.debug('Refund failed: Gateway declined refund');
            return false;
        }
        
        // STEP 4: Log refund transaction
        this.logTransaction('REFUNDED');
        
        // Log success
        System.debug('Credit card payment refunded successfully');
        
        // Return true to indicate success
        return true;
    }
    
    // ═══════════════════════════════════════════════════════
    // ADDITIONAL METHODS (Credit Card Specific)
    // ═══════════════════════════════════════════════════════
    
    /**
     * Get Masked Card Number
     * 
     * PURPOSE:
     * - Returns card number with middle digits masked
     * - Security best practice: never display full card number
     * 
     * EXAMPLE:
     * - Input: "1234567890123456"
     * - Output: "1234********3456"
     * 
     * @return String - Masked card number
     */
    public String getMaskedCardNumber() {
        // Check if card number exists
        if (String.isBlank(this.cardNumber)) {
            return '';
        }
        
        // Get card number length
        Integer length = this.cardNumber.length();
        
        // If card number is too short, return as is
        if (length < 8) {
            return this.cardNumber;
        }
        
        // Extract first 4 digits
        String first4 = this.cardNumber.substring(0, 4);
        
        // Extract last 4 digits
        String last4 = this.cardNumber.substring(length - 4);
        
        // Create masked middle section
        // Number of asterisks = total length - 8 (first 4 + last 4)
        String masked = '';
        for (Integer i = 0; i < length - 8; i++) {
            masked += '*';
        }
        
        // Combine and return
        return first4 + masked + last4;
    }
}
