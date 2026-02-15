public class PhoneLengthValidator implements Validator {
    
    public void validate(List<Lead> records) {
        for (Lead l : records) {
            if (l.Phone != null && l.Phone.length() != 10) {
                l.addError('Phone must be 10 digits');
            }
        }
    }
}
