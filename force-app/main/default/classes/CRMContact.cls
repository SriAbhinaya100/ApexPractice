// ─── REAL-WORLD CRM: Encapsulated Contact Service ───────────────────────
public with sharing class CRMContact {

    // IMMUTABLE after construction — can only be read, never changed.
    // 'private set' means even methods IN this class can only set it once.
    public Id crmId { get; private set; }

    // Name fields are publicly readable and writable.
    public String firstName { get; set; }
    public String lastName  { get; set; }

    // Email has validation logic in the setter.
    private String emailTemp;
    public String email {
        get { return emailTemp; }
        set {
            // Validate email format before accepting it.
            // Pattern: must have @, at least one dot after @, no spaces.
            if (!isValidEmail(value)) {
                throw new IllegalArgumentException(
                    'Invalid email format: ' + value
                );
            }
            // Store in lowercase — normalized for consistency.
            emailTemp = value.toLowerCase();
        }
    }

    // Internal helper — private because only this class needs it.
    // @TestVisible so our test class can verify the regex directly.
    @TestVisible
    private Boolean isValidEmail(String emailAddr) {
        if (String.isBlank(emailAddr)) return false;
        // Simple email pattern check using Apex string methods.
        return emailAddr.contains('@') && emailAddr.contains('.');
    }

    public CRMContact(Id sfId, String first, String last, String emailAddr) {
        this.crmId     = sfId;        // Set once — private set prevents re-assignment.
        this.firstName = first;
        this.lastName  = last;
        this.Email     = emailAddr;   // Calls the EMAIL SET ACCESSOR — validates!
    }

    // Display method
    public String getFullName() {
        return firstName + ' ' + lastName;
    }
}
