/**
 * @description Processes CampaignMember and delegates notifications via injected Notification strategy.
 * Uses constructor injection to follow Dependency Injection and promote testability.
 * Note: Avoid System.debug in production per project rules; replaced with status field exposure method.
 */
public with sharing class CampaignMemberProcessor {
    private Notification notifier;
    private String lastNotificationStatus;

    /**
     * @description Constructs the processor with a Notification strategy.
     * @param notifier The Notification implementation to use (e.g., EmailNotificationService, SMSNotificationService)
     */
    public CampaignMemberProcessor(Notification notifier) {
        this.notifier = notifier;
    }

    /**
     * @description Processes a CampaignMember and sends a notification using the injected notifier.
     * Replace mock behavior with real logic as needed.
     * @param cm CampaignMember record to process
     */
    public void processMember(CampaignMember cm) {
        // Business logic related to CampaignMember can be added here.
        notifier.send();
        // System.debug('Notification Status: ' + notifier.getStatus());
        lastNotificationStatus = notifier.getStatus();
    }

    /**
     * @description Exposes the last notification status captured during processing.
     * @return Status string or null if not processed yet
     */
    public String getLastNotificationStatus() {
        return lastNotificationStatus;
    }



    /*
    USAGE EXAMPLE
    CampaignMember cm = [SELECT Id FROM CampaignMember LIMIT 1];

// Email
CampaignMemberProcessor emailProcessor =
    new CampaignMemberProcessor(new EmailNotificationService());
emailProcessor.processMember(cm);

// SMS
CampaignMemberProcessor smsProcessor =
    new CampaignMemberProcessor(new SMSNotificationService());
smsProcessor.processMember(cm);
*/
}
