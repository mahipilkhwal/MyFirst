/**
 * @description Interface for SMS-based notifications.
 * Implementations should encapsulate channel-specific behavior and be bulk-safe.
 */
public interface SMSNotifier {
    /**
     * @description Sends an SMS notification.
     */
    void sendSMS();

    /**
     * @description Returns the current status of the SMS notification (e.g., &#34;PENDING&#34;, &#34;SENT&#34;, &#34;FAILED&#34;).
     * @return String representing the status
     */
    String getStatus();
}
