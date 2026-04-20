// ─── COMPLETE CLASS ANATOMY ─────────────────────────────────────────────
// 'public' is the access modifier.
//   It means this class can be used by any code in the same org.
// 'with sharing' means Salesforce sharing rules are enforced.
//   Records the running user can't see won't be visible in SOQL inside this class.
// 'class' keyword — tells Apex this is a class definition (not an interface/enum).
// 'BankAccount' is the class name — follows PascalCase convention in Apex.
public with sharing class BankAccount {

    // ─── CONSTANTS ────────────────────────────────────────────────────────
    // 'public' — anyone can read this constant.
    // 'static' — belongs to the CLASS itself, not to any individual object.
    //            You access it as BankAccount.MAX_OVERDRAFT, never on an instance.
    // 'final' — the value CANNOT be changed after it is set. It is immutable.
    // 'Decimal' — the data type. Decimal is used for currency/financial math in Apex.
    // 'MAX_OVERDRAFT' — SCREAMING_SNAKE_CASE is the Apex convention for constants.
    public static final Decimal MAX_OVERDRAFT = 500.00;

    // ─── INSTANCE VARIABLES (FIELDS) ────────────────────────────────────
    // 'private' — only code INSIDE this class can read or write this field.
    //             External code must use the getter/setter methods we provide.
    // 'String' — a text data type. accountNumber holds the account's ID string.
    private String accountNumber;

    // 'private' — hidden from outside.
    // 'Decimal' — precise numeric type. Use Decimal (not Double) for money in Apex.
    // 'balance' — starts as null until the constructor sets it.
    private Decimal balance;

    // 'private' — internal flag.
    // 'Boolean' — can only be true or false.
    // 'isActive' — tracks whether this account is currently in use.
    private Boolean isActive;

    // 'private' — hidden list of past transactions.
    // 'List<String>' — a dynamic array of String values.
    // 'transactionHistory' — stores audit trail of operations.
    private List<String> transactionHistory;

    // ─── STATIC VARIABLE ─────────────────────────────────────────────────
    // 'private static' — belongs to the class; ONE copy shared across ALL objects.
    // 'Integer' — whole number data type.
    // 'totalAccountsCreated' — tracks how many BankAccount objects have been made.
    //   Every time a new BankAccount is created, this counter goes up by 1.
    private static Integer totalAccountsCreated = 0;

    // ─── DEFAULT CONSTRUCTOR ─────────────────────────────────────────────
    // A constructor has the SAME NAME as the class and NO return type.
    // 'public' — anyone can create a BankAccount object using: new BankAccount()
    // This is the DEFAULT (no-argument) constructor.
    public BankAccount() {
        // 'this.accountNumber' — 'this' refers to the current object being created.
        // We're setting the accountNumber field of THIS specific object.
        // 'String.valueOf(System.currentTimeMillis())' — generates a unique number
        //   using the current timestamp in milliseconds as the account number.
        this.accountNumber = 'ACC-' + String.valueOf(System.currentTimeMillis());

        // 'this.balance' — initialize the balance of this new account to zero.
        this.balance = 0.00;

        // 'this.isActive' — set the account to active when created.
        this.isActive = true;

        // 'new List<String>()' — create an empty list to hold transaction records.
        // We always initialize collections to avoid NullPointerException later.
        this.transactionHistory = new List<String>();
        System.debug('Constructor transactionHistory: '+transactionHistory);

        // 'totalAccountsCreated' — no 'this' needed for static variables.
        // We increment the class-level counter each time an account is created.
        totalAccountsCreated++;
    }

    // ─── PARAMETERIZED CONSTRUCTOR ───────────────────────────────────────
    // This constructor accepts an initial deposit when creating the account.
    // 'Decimal initialDeposit' — the parameter passed in by the caller.
    public BankAccount(Decimal initialDeposit) {
        // 'this()' — calls the DEFAULT constructor defined above.
        //   This sets accountNumber, balance to 0, isActive, transactionHistory.
        //   Constructor chaining avoids duplicating initialization logic.
        this();

        // Now override the balance with the provided initial deposit.
        // At this point, balance was set to 0 by the default constructor.
        // We replace it with the actual starting amount.
        this.balance = initialDeposit;

        // Record this initial deposit in the transaction history.
        // 'add()' appends a String to our list.
        this.transactionHistory.add('Initial deposit: ' + initialDeposit);
        System.debug('Parameterized Constructor transactionHistory: '+transactionHistory);
    }

    // ─── INSTANCE METHOD ────────────────────────────────────────────────
    // 'public' — callable by any code that has a BankAccount reference.
    // 'void' — this method does NOT return a value.
    // 'deposit' — the method name (camelCase convention in Apex).
    // 'Decimal amount' — the parameter: how much to deposit.
    public void deposit(Decimal amount) {
        // Validation: We check that the deposit amount is positive.
        // 'amount <= 0' — if someone tries to deposit zero or negative, we reject it.
        if (amount <= 0) {
            // 'throw' — stops execution and raises an error.
            // 'new IllegalArgumentException(...)' — creates a specific error type.
            // The message will appear in System.debug and error logs.
            throw new IllegalArgumentException('Deposit amount must be positive. Got: ' + amount);
        }

        // 'this.balance' — add the amount to this account's current balance.
        // '+=' is shorthand for: this.balance = this.balance + amount;
        this.balance += amount;
        System.debug('Before Deposit transactionHistory: '+transactionHistory);

        // Log the transaction to the history list with a timestamp.
        // 'Datetime.now()' — current date and time.
        // String concatenation '+' builds the full log message.
        this.transactionHistory.add('[' + Datetime.now() + '] Deposit: +' + amount
            + ' | New balance: ' + this.balance);
        System.debug('After Deposit transactionHistory: '+transactionHistory);
    }

    // ─── METHOD THAT RETURNS A VALUE ─────────────────────────────────────
    // 'Boolean' — this method RETURNS true or false.
    // 'withdraw' — performs a withdrawal if funds are sufficient.
    // Returns true if successful, false if it fails.
    public Boolean withdraw(Decimal amount) {
        // Check 1: Amount must be positive.
        if (amount <= 0) {
            throw new IllegalArgumentException('Withdrawal must be positive. Got: ' + amount);
        }

        // Check 2: Account must be active.
        // '!' is the NOT operator. 'if (!this.isActive)' means 'if NOT active'.
        if (!this.isActive) {
            //throw new IllegalStateException('Cannot withdraw from an inactive account.');
        }

        // Check 3: Must have sufficient funds (can go into overdraft up to MAX_OVERDRAFT).
        // 'this.balance - amount' — calculate what the balance would be after withdrawal.
        // '< -MAX_OVERDRAFT' — check if it would exceed the overdraft limit.
        if ((this.balance - amount) < -MAX_OVERDRAFT) {
            // Return false to signal the withdrawal failed — do NOT throw here
            // because insufficient funds is a valid business case, not a bug.
            return false;
        }

        // All checks passed — perform the withdrawal.
        this.balance -= amount;   // Subtract from balance (short for balance = balance - amount)

        System.debug('Before Withdraw transactionHistory: '+transactionHistory);

        // Log the transaction.
        this.transactionHistory.add('[' + Datetime.now() + '] Withdrawal: -' + amount
            + ' | New balance: ' + this.balance);

        System.debug('After Withdraw transactionHistory: '+transactionHistory);

        return true;   // Signal success to the caller.
    }

    // ─── GETTER METHODS ───────────────────────────────────────────────────
    // Getters provide READ-ONLY access to private fields.
    // The outside world CAN read the balance but CANNOT change it directly.
    public Decimal getBalance() {
        return this.balance;   // 'return' sends the value back to the caller.
    }

    public String getAccountNumber() {
        return this.accountNumber;
    }

    public Boolean getIsActive() {
        return this.isActive;
    }

    // Getter returns an UNMODIFIABLE copy to prevent external code from
    // adding fake transactions to the history list directly.
    // 'List<String>' — the return type is a list of strings.
    public List<String> getTransactionHistory() {
        // 'new List<String>(this.transactionHistory)' creates a COPY.
        // The caller gets the same data but cannot modify our internal list.
        return new List<String>(this.transactionHistory);
    }

    // ─── STATIC METHOD ────────────────────────────────────────────────────
    // 'static' — this method belongs to the CLASS, not to any object.
    // You call it as: BankAccount.getTotalAccountsCreated()
    // NOT as: myAccount.getTotalAccountsCreated() (though Apex allows it, it's misleading)
    public static Integer getTotalAccountsCreated() {
        return totalAccountsCreated;
    }

    // ─── toString-EQUIVALENT ─────────────────────────────────────────────
    // Apex doesn't have automatic toString() override like Java.
    // We create a display method manually.
    public String display() {
        // String.format-style concatenation showing all key account info.
        return 'BankAccount[' + this.accountNumber + ']'
             + ' Balance: $' + this.balance.setScale(2)   // setScale(2) = 2 decimal places
             + ' Active: ' + this.isActive;
    }
}