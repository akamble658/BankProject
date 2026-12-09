trigger CustomerTrigger on Customer__c (after insert, after update, after delete, after undelete) {

    if(Trigger.isAfter && Trigger.isInsert){
        CustomerTriggerHandler.SendToWebHook(Trigger.new);
    }
    
     System.debug('=== Customer Trigger Fired ===');
    if(Trigger.isAfter && Trigger.isInsert){
        CustomerTriggerHandler.sendToPlatformEvent(
            Trigger.New
        );
    }
    
    CustomerTriggerHandler.TotalCustomerCount(Trigger.new, Trigger.old);
}