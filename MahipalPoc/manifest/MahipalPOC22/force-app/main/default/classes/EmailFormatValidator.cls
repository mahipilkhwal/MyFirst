/**
 * EmailFormatValidator
 * Validates Lead email addresses and adds user-friendly errors on invalid formats.
 *
 * Requirements:
 * - Bulk-safe: iterates over provided list only
 * - No SOQL/DML in loops
 * - Uses addError for per-record validation feedback
 */
public class EmailFormatValidator implements Validator {
    public void validate(List<Lead> records) {
        if (records == null || records.isEmpty()) {
            return;
        }
        for (Lead l : records) {
            if (l == null) {
                continue;
            }
            if (l.Email != null && !isValidEmail(l.Email)) {
                l.addError('Invalid Email format');
            }
        }
    }

    private Boolean isValidEmail(String email) {
        if (String.isBlank(email)) {
            return false;
        }
        Pattern pattern = Pattern.compile('^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\\\\.[A-Za-z]{2,}$');
        Matcher matcher = pattern.matcher(email);
        return matcher.matches();
    }
}
