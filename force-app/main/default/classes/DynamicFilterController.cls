public with sharing class DynamicFilterController{

    @AuraEnabled(cacheable=true)
public static List<String> getObjects() {

    List<String> objectNames = new List<String>();

    Map<String, Schema.SObjectType> objects =
        Schema.getGlobalDescribe();

    objectNames.addAll(objects.keySet());

    objectNames.sort();

    return objectNames;
}
    @AuraEnabled(cacheable=true)
    public static List<String> getFields(String objectName){

        Map<String, Schema.SObjectField> fieldMap =
            Schema.getGlobalDescribe()
                  .get(objectName)
                  .getDescribe()
                  .fields.getMap();

        return new List<String>(fieldMap.keySet());
    }

    @AuraEnabled
    public static List<SObject> searchRecords(
        String objectName,
        String fieldName,
        String fieldValue
    ){

        String query =
            'SELECT Id, Name FROM ' + objectName +
            ' WHERE ' + fieldName +
            ' LIKE \'%' + fieldValue + '%\'';

        return Database.query(query);
    }
}