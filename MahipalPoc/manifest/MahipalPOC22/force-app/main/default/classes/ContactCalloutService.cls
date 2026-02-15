/**
 * @description Service to send a contact update to an external endpoint.
 * Exposed for Aura/LWC via @AuraEnabled. Centralize endpoint and HTTP details in a service layer.
 * NOTE: Prefer delegating HTTP to an existing service (e.g., MockerCalloutService/MockerApiService).
 */
public with sharing class ContactCalloutService {

    /**
     * Sends a JSON payload with Contact info to an external system.
     * Consider moving endpoint/config to a Named Credential and delegating to a reusable HTTP service.
     *
     * @param contactId Id of the Contact to send
     * @return 'Success' on 200/201 response
     * @throws AuraHandledException when the callout fails
     */
    @AuraEnabled
    public static String sendContactUpdate(Id contactId) {
        if (contactId == null) {
            throw new AuraHandledException('Contact Id is required');
        }

        // Query minimal fields needed
        Contact con = [
            SELECT Id, Name
            FROM Contact
            WHERE Id = :contactId
            LIMIT 1
        ];

        Http http = new Http();
        HttpRequest req = new HttpRequest();

        // TODO: Move to Named Credential and/or use MockerCalloutService for consistency
        req.setEndpoint('callout:MockerAPI');
        req.setMethod('PUT');
        req.setHeader('Content-Type', 'application/json');

        Map<String, Object> body = new Map<String, Object>();
        body.put('contactId', con.Id);
        body.put('name', con.Name);

        req.setBody(JSON.serialize(body));

        try {
            HttpResponse res = http.send(req);

            Integer status = res.getStatusCode();
            if (status == 200 || status == 201) {
                return 'Success';
            }
            // Surface response body for client-handled messaging
            throw new AuraHandledException('Callout failed: ' + res.getBody());
        } catch (Exception e) {
            // Translate unexpected exceptions to AuraHandledException
            throw new AuraHandledException('Callout error: ' + e.getMessage());
        }
    }
}
