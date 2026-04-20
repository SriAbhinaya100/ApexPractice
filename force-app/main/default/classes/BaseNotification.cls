// ─── VIRTUAL BASE CLASS ──────────────────────────────────────────────────
// 'virtual' — this class CAN be extended by child classes.
//   Without 'virtual', the class is implicitly final and CANNOT be extended.
// 'with sharing' — sharing rules are enforced when this class runs SOQL.
public virtual with sharing class BaseNotification {

    // 'protected' — child classes CAN read/write these fields.
    // 'private' would hide them from children — use 'protected' in base classes.
    protected String recipientEmail;
    protected String subject;
    protected String body;
    protected Datetime scheduledTime;

    // Constructor: initializes common notification fields.
    // Any child class constructor can call this with super().
    public BaseNotification(String email, String subject, String body) {
        this.recipientEmail = email;
        this.subject        = subject;
        this.body           = body;
        this.scheduledTime  = Datetime.now();  // Default: send immediately
    }

    // ── VIRTUAL METHOD ────────────────────────────────────────────────────
    // 'virtual' — child classes MAY override this, but they don't have to.
    // If they don't override, this default implementation runs.
    // Returns a formatted string representation of the notification.
    public virtual String formatMessage() {
        // 'return' — sends back this formatted string to the caller.
        return 'Subject: ' + subject + ' To: ' + recipientEmail + ' ' + body;
    }

    // ── VIRTUAL METHOD: send ──────────────────────────────────────────────
    // Default: sends email. Child classes can override to send via SMS, Slack, etc.
    public virtual void send() {
        // Messaging.SingleEmailMessage is Salesforce's built-in email class.
        Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
        mail.setToAddresses(new List<String>{ recipientEmail });
        mail.setSubject(subject);
        mail.setPlainTextBody(body);
        Messaging.sendEmail(new List<Messaging.SingleEmailMessage>{ mail });
        System.debug('Email sent to: ' + recipientEmail);
    }

    // ── NON-VIRTUAL METHOD ────────────────────────────────────────────────
    // No 'virtual' keyword — child classes CANNOT override this.
    // This is intentional: scheduling logic must be the same for everyone.
    public void schedule(Datetime sendAt) {
        this.scheduledTime = sendAt;
    }
}