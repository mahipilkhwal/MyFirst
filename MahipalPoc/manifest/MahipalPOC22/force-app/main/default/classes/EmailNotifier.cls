/**
 * @description Interface for email-based notifications.
 * Implementations should encapsulate channel-specific behavior and be bulk-safe.
 */
public interface EmailNotifier {
    /**
     * @description Sends an email notification.
     */
    void sendEmail();

    /**
     * @description Returns the current status of the email notification (e.g., &#34;PENDING&#34;, &#34;SENT&#34;, &#34;FAILED&#34;).
     * @return String representing the status
     */
    String getStatus();
}
