trigger CaseTrigger on Case (after insert) {
    CaseIntegrationService.sendCases(Trigger.new);
}
/*
USAGE Example 
Case c = new Case(
    Subject = 'Test Fire and Forget',
    Status = 'New',
    Origin = 'Phone'
);

insert c;

*/ 