public with sharing class BranchController {
     @AuraEnabled(cacheable = true)
    public static List<Branch__c> getBranches(){
        return [Select Id, 
        Name, Branch_Code__c,
        Address__c,Phone__c,
        State__c  from Branch__c ];
    }
}