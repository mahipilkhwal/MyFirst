/**
 * Interface for validating Lead records.
 * Implementations must be bulk-safe, avoid SOQL/DML in loops,
 * and use Database methods with proper exception handling.
 *
 * Example:
 * public class LeadValidator implements Validator {
 *     public void validate(List<Lead> records) {
 *         // perform validations, throw AuraHandledException or addErrors as needed
 *     }
 * }
 */
public interface Validator {
    void validate(List<Lead> records);
}
