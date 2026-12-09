public with sharing class CustomerCreatedEventHandler {

    public static void process(List<CustomerPlatformEvent__e> events){

        Set<Id> customerIds = new Set<Id>();

        for(CustomerPlatformEvent__e evt : events){

            if(evt.Customer_Id__c != null){
                customerIds.add((Id)evt.Customer_Id__c);
            }
        }

        if(!customerIds.isEmpty()){
              System.debug('=== Event Handler Started ===');
        System.debug('Event Count : ' + events.size());
            System.enqueueJob(new CustomerWebhookQueueable(customerIds));
        }
    }
}