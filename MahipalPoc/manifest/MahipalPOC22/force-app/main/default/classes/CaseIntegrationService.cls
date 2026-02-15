public class CaseIntegrationService {

    public static void sendCases(List<Case> cases) {
        System.enqueueJob(new CaseCalloutQueueable(cases));
    }

}
