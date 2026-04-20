// ─── CHILD CLASS: SMS NOTIFICATION ───────────────────────────────────────
// 'extends BaseNotification' — SmsNotification INHERITS everything from BaseNotification.
//   It gets: recipientEmail, subject, body, scheduledTime, schedule(), etc.
public class SmsNotification extends BaseNotification {

    // New field specific to SMS — the base class doesn't have this.
    private String phoneNumber;

    // CHILD CONSTRUCTOR.
    // Parameters include phoneNumber which the base class doesn't need.
    public SmsNotification(String phone, String email, String msg) {
        // 'super(...)' — MUST call the parent constructor FIRST.
        //   This initializes all the inherited fields (email, subject, body).
        //   'super' must be the FIRST statement in the child constructor.
        super(email, 'SMS Alert', msg);

        // Now set the SMS-specific field.
        this.phoneNumber = phone;
    }

    // 'override' — we're REPLACING the parent's send() method.
    // 'override' is REQUIRED in Apex when overriding a virtual method.
    //   Without 'override', Apex throws a compile error.
    public override void send() {
        // Our SMS implementation — instead of email, we'd call an SMS API.
        System.debug('Sending SMS to: ' + phoneNumber + ' | Message: ' + body);
        // In production: call Twilio/AWS SNS REST API here.
    }

    // 'override' — customize how the message is formatted for SMS.
    //   SMS has a 160-character limit, so we truncate.
    public override String formatMessage() {
        // First call the PARENT's version with 'super.formatMessage()'
        // to get the base format, then add our SMS-specific modification.
        String baseMsg = super.formatMessage();

        // If message is over 160 chars, truncate and add '...'
        if (baseMsg.length() > 160) {
            return baseMsg.substring(0, 157) + '...';
        }
        return baseMsg;
    }
}
