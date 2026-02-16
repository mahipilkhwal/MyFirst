/**
 * @description Schedulable class to execute the AccountSyncBatch job on a recurring basis.
 * This class provides a mechanism to automate the synchronization of Account records
 * to an external API according to a specified schedule.
 *
 * Usage:
 *   Schedule the job via Setup > Automation > Scheduled Jobs:
 *   Class: AccountSyncScheduler
 *   Cron Expression: 0 0 2 * * ? (Daily at 2 AM)
 *
 * Notes:
 * - The batch job is executed with a batch size of 200 records.
 * - This scheduler assumes AccountSyncBatch is properly implemented and deployed.
 * 
 * String cron = '0 0 2 * * ?'; // daily at 2 AM

System.schedule(
    'Daily Account Sync',
    cron,
    new AccountSyncScheduler()
);

 */
global class AccountSyncScheduler implements Schedulable {

    /**
     * Executes the scheduled batch job.
     * This method is invoked by the Salesforce scheduler.
     *
     * @param sc The SchedulableContext object containing scheduling information
     */
    global void execute(SchedulableContext sc) {
        // Execute the AccountSyncBatch with a batch size of 200
        Database.executeBatch(new AccountSyncBatch(), 200);
    }
}
