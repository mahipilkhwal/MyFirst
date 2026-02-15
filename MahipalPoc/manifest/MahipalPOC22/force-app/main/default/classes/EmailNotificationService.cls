/**
 * @description Concrete service for sending Email notifications.
 * Implements Notification and EmailNotifier contracts.
 * Note: Avoid System.debug in production per project rules; used here only as placeholder.
 */
public with sharing class EmailNotificationService implements Notification, EmailNotifier {
    private String status;

    /**
     * @description Sends a notification via the channel defined by this service.
     * Delegates to sendEmail().
     */
    public void send() {
        sendEmail();
    }

    /**
     * @description Sends an email notification. Replace mock logic with real implementation.
     * Ensure bulk safety and no DML/SOQL in loops in concrete implementations.
     */
    public void sendEmail() {
        // Mock Email logic
        // System.debug('Sending Email...');
        status = 'EMAIL_SENT';
    }

    /**
     * @description Returns the current status of the notification.
     * @return Status string (e.g., 'EMAIL_SENT')
     */
    public String getStatus() {
        return status;
    }
}
