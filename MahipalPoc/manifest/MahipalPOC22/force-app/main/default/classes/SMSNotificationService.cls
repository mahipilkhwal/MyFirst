/**
 * @description Concrete service for sending SMS notifications.
 * Implements Notification and SMSNotifier contracts.
 * Note: Avoid System.debug in production per project rules; used here only as placeholder.
 */
public with sharing class SMSNotificationService implements Notification, SMSNotifier {
    private String status;

    /**
     * @description Sends a notification via the channel defined by this service.
     * Delegates to sendSMS().
     */
    public void send() {
        sendSMS();
    }

    /**
     * @description Sends an SMS notification. Replace mock logic with real implementation.
     * Ensure bulk safety and no DML/SOQL in loops in concrete implementations.
     */
    public void sendSMS() {
        // Mock SMS logic
        // System.debug('Sending SMS...');
        status = 'SMS_SENT';
    }

    /**
     * @description Returns the current status of the notification.
     * @return Status string (e.g., 'SMS_SENT')
     */
    public String getStatus() {
        return status;
    }
}
