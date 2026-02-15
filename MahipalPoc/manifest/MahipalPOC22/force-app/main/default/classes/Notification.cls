/**
 * @description Interface representing a generic notification.
 * Implementations should encapsulate the channel-specific behavior (e.g., Email, SMS, Push).
 * Keep implementations bulk-safe and avoid DML/SOQL in loops.
 */
public interface Notification {
    /**
     * @description Sends the notification.
     * Implementations must handle errors gracefully and avoid throwing unhandled exceptions.
     */
    void send();

    /**
     * @description Returns the current status of the notification (e.g., &#34;PENDING&#34;, &#34;SENT&#34;, &#34;FAILED&#34;).
     * Prefer using an enum in concrete implementations to avoid magic strings.
     * @return String representing the status
     */
    String getStatus();
}
