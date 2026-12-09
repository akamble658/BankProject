trigger CustomerCreatedEventTrigger
on CustomerPlatformEvent__e (after insert) {
System.debug('=== Platform Event Trigger Fired ===');
     System.debug('PE Trigger Started');

    System.debug('Record Count : ' + Trigger.New.size());
    CustomerCreatedEventHandler.process(
        Trigger.New
    );
}