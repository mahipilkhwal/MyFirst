public class LeadService {
    
    public static void insertLeads() {
        
        List<Lead> leads = new List<Lead>();
        
        for (Integer i = 0; i < 10; i++) {
            leads.add(new Lead(
                LastName = 'Test ' + i,
                Company = 'ABC Corp',
                Email = (Math.mod(i, 2) == 0) ? 'valid@email.com' : 'invalid-email',
                Phone = (Math.mod(i, 3)  == 0) ? '1234567890' : '12345'
            ));
        }
        
        // Inject validators
        List<Validator> validators = new List<Validator>{
            new EmailFormatValidator(),
            new PhoneLengthValidator()
        };
        
        ValidationEngine engine = new ValidationEngine(validators);
        
        engine.validate(leads);
        
        insert leads;
    }
}
