trigger BranchTrigger on Branch__c (before insert, before update) {
	BranchTriggerHandler.UpdateBranch(Trigger.new, Trigger.old);
}