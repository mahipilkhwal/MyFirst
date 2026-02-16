global with sharing class AccountSyncBatch 
implements Database.Batchable<SObject>, Database.AllowsCallouts {

    global Database.QueryLocator start(Database.BatchableContext bc) {

        return Database.getQueryLocator(
            'SELECT Id, Name, Industry, Phone FROM Account LIMIT 5000'
        );
    }

    global void execute(Database.BatchableContext bc, List<Account> scope) {

        List<Map<String, Object>> payload = new List<Map<String, Object>>();

        for(Account acc : scope){

            Map<String, Object> accMap = new Map<String, Object>();

            accMap.put('accountId', acc.Id);
            accMap.put('name', acc.Name);
            accMap.put('industry', acc.Industry);
            accMap.put('phone', acc.Phone);

            payload.add(accMap);
        }

        sendToExternalAPI(payload);
    }

    global void finish(Database.BatchableContext bc){

        System.debug('Account Sync Batch Finished');

    }

    private void sendToExternalAPI(List<Map<String, Object>> payload){

        try{

            Http http = new Http();
            HttpRequest req = new HttpRequest();

            req.setEndpoint('callout:MockerAPI');
            req.setMethod('POST');
            req.setHeader('Content-Type', 'application/json');

            req.setBody(JSON.serialize(payload));

            HttpResponse res = http.send(req);

            if(res.getStatusCode() != 200 && res.getStatusCode() != 201){

                System.debug('Error: ' + res.getBody());

            }

        }
        catch(Exception e){

            System.debug('Callout Exception: ' + e.getMessage());

        }

    }
}
