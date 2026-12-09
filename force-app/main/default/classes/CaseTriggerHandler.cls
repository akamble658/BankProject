public class CaseTriggerHandler {

    public static void AttachCustomer(List<Case> newCases) {

        Set<String> emailSet = new Set<String>();

        for(Case c : newCases) {
            if(String.isNotBlank(c.SuppliedEmail)) {
                emailSet.add(c.SuppliedEmail);
            }
        }

        Map<String, Id> emailToCustomerMap = new Map<String, Id>();

        for(Customer__c cust : [
            SELECT Id, Email__c
            FROM Customer__c
            WHERE Email__c IN :emailSet
        ]) {
            emailToCustomerMap.put(cust.Email__c, cust.Id);
        }

        for(Case c : newCases) {
            if(emailToCustomerMap.containsKey(c.SuppliedEmail)) {
                c.Customer__c = emailToCustomerMap.get(c.SuppliedEmail);
            }
        }
    }
}