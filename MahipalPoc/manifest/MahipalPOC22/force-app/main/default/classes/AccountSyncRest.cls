@RestResource(urlMapping='/Sync/*')
global with sharing class AccountSyncRest {

    @HttpPost
    global static String receiveUpdates(){

        RestRequest req = RestContext.request;

        try{

            String body = req.requestBody.toString();

            List<Object> updates = (List<Object>) JSON.deserializeUntyped(body);

            List<Account> accountsToUpdate = new List<Account>();

            for(Object obj : updates){

                Map<String, Object> accMap = (Map<String, Object>) obj;

                Account acc = new Account();

                acc.Id = (String) accMap.get('accountId');

                if(accMap.containsKey('name'))
                    acc.Name = (String) accMap.get('name');

                if(accMap.containsKey('industry'))
                    acc.Industry = (String) accMap.get('industry');

                accountsToUpdate.add(acc);
            }

            if(!accountsToUpdate.isEmpty())
                update accountsToUpdate;

            return 'Success';

        }
        catch(Exception e){

            RestContext.response.statusCode = 500;

            return 'Error: ' + e.getMessage();

        }
    }
}
