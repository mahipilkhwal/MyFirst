public class CaseCalloutQueueable implements Queueable, Database.AllowsCallouts {

    private List<Case> caseList;

    // Constructor receives Cases
    public CaseCalloutQueueable(List<Case> caseList) {
        this.caseList = caseList;
    }

    public void execute(QueueableContext context) {

        Http http = new Http();

        for(Case c : caseList) {

            try {

                HttpRequest req = new HttpRequest();

                req.setEndpoint('callout:MockerJWT');
                req.setMethod('POST');
                req.setHeader('Content-Type', 'application/json');

                // Create payload
                Map<String, Object> payload = new Map<String, Object>{
                    'caseId' => c.Id,
                    'subject' => c.Subject
                };

                req.setBody(JSON.serialize(payload));

                // Fire and Forget → We don't care about response
                HttpResponse res = http.send(req);

                System.debug('Callout sent for Case: ' + c.Id+res.getBody());

            } catch(Exception e) {

                System.debug('Callout failed: ' + e.getMessage());

            }
        }
    }
}
