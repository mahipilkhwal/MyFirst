public class ValidationEngine {
    
    private List<Validator> validators;
    
    public ValidationEngine(List<Validator> validators) {
        this.validators = validators;
    }
    
    public void validate(List<Lead> records) {
        for (Validator v : validators) {
            v.validate(records);
        }
    }
}
