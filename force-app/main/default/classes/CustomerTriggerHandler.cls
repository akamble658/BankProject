public with sharing class CustomerTriggerHandler {
   public static void sendToWebhook(List<Customer__c> customers){

        Set<Id> customerIds = new Set<Id>();

        for(Customer__c cust : customers){
            customerIds.add(cust.Id);
        }

        if(!customerIds.isEmpty()){
            CustomerFuture.sendCustomer(customerIds);
        }
    }
    
    public static void sendToPlatformEvent(List<Customer__c> customers){
        System.debug('=== CustomerTriggerHandler Started ===');
        List<CustomerPlatformEvent__e> eventList = new List<CustomerPlatformEvent__e>();

        for(Customer__c cust : customers){
             System.debug('Customer Id : ' + cust.Id);
            eventList.add(new CustomerPlatformEvent__e(Customer_Id__c = String.valueOf(cust.Id)));
        }

        if(!eventList.isEmpty()){
             Database.SaveResult[] results = EventBus.publish(eventList);

			for(Database.SaveResult sr : results){
    		System.debug('Success ==> ' + sr.isSuccess());
			}
            
            EventBus.publish(eventList);
        }
    }
    
    public static void TotalCustomerCount(List<Customer__c> newrec, List<Customer__c> oldrec){
        set<Id> accountids = new set<Id>();
        if(newrec != null){
            for(Customer__c cust : newrec){
                if(cust.Branch__c != null){
                    accountids.add(cust.Branch__c);
                }   
            }
        }
        if(oldrec != null){
            for(Customer__c cust : oldrec){
                if(cust.Branch__c != null){
                    accountids.add(cust.Branch__c);
                }   
            }
        }
        
        List<AggregateResult> arlist = [Select Branch__c br, Count(Id) totalcount from Customer__c Where Branch__c In: accountids  Group by Branch__c];
        Map<Id, Integer> custMap = new Map<Id, Integer>();
        for(AggregateResult ar : arlist){
            custMap.put((Id)ar.get('br'),(Integer)ar.get('totalcount'));
        }
        List<Branch__c> brlist = new List<Branch__c>();
        for(Id cId : accountids){
            Branch__c brr = new Branch__c();
            brr.Id = cId;
            brr.Total_Customer_Account__c = custMap.containsKey(cId) ? custMap.get(cId) : 0 ;
            brlist.add(brr);
        }
        if(!brlist.isEmpty()){
            update brlist;
        }
        
    }
	
}