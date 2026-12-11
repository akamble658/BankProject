public with sharing class ServiceRequestController {
    @AuraEnabled
    public static Id CreateServiceRequest(Id customerId,
            String subject,
            String description,
            String priority){
        try {
             Service_Request__c sr = new Service_Request__c(
            Customer__c = customerId,
            Subject__c = subject,
            Description__c = description,
            Priority__c = priority,
            Status__c = 'Open'
        );

        insert sr;

        return sr.Id;
            
        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }
    
}