@RestResource(urlMapping='/customerWebhook/*')
global with sharing class CustomerWebhookAPI {

    @HttpPost
    global static void createContact() {

        String requestBody =
            RestContext.request.requestBody.toString();

        Map<String,Object> data =
            (Map<String,Object>)
            JSON.deserializeUntyped(requestBody);

        Contact con = new Contact(
            FirstName = (String)data.get('firstName'),
            LastName  = (String)data.get('lastName'),
            Email     = (String)data.get('email'),
            MobilePhone = (String)data.get('mobile')
        );

        insert con;
    }
}