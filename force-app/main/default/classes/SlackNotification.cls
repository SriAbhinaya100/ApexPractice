// ─── CHILD CLASS: SLACK NOTIFICATION ─────────────────────────────────────
// Another subclass with a completely different 'send' implementation.
public class SlackNotification extends BaseNotification {
    private String slackChannel;
    private String webhookUrl;

    public SlackNotification(String channel, String url, String email,
                              String subj, String msg) {
        super(email, subj, msg);    // Call parent constructor.
        this.slackChannel = channel;
        this.webhookUrl   = url;
    }

    public override void send() {
        // Would call Slack webhook API in production.
        System.debug('Sending to Slack channel #' + slackChannel + ': ' + body);
    }

    // Does NOT override formatMessage() — so BaseNotification.formatMessage() is used.
}
