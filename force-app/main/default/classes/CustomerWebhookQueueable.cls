public class CustomerWebhookQueueable
implements Queueable, Database.AllowsCallouts {

    private Set<Id> customerIds;

    public CustomerWebhookQueueable(Set<Id> customerIds) {
        this.customerIds = customerIds;
    }

    public void execute(QueueableContext qc) {

        List<Customer__c> customerList = [
            SELECT Id,Name,First_Name__c,Middle_Name__c,Last_Name__c, Email__c, Mobile__c, Gender__c, Date_Of_Birth__c,Aadhar_Number__c,Address__c,
                City__c, State__c, Country__c, Customer_Type__c, Customer_Status__c,
                KYC_Status__c,
                Annual_Income__c,
                Number_Of_Loan__c,
                Branch__c
            FROM Customer__c
            WHERE Id IN :customerIds
        ];
		System.debug('CustomerList ---> '+customerList);
        Http http = new Http();

        for(Customer__c cust : customerList) {

            HttpRequest req = new HttpRequest();
         //   req.setEndpoint('https://webhook.site/c558c7c2-1ba3-4c53-8527-a4e9de9ddb33');
            req.setEndpoint('https://webhook.site/d957d1ea-a645-46d3-939c-075f976ee238');
            req.setMethod('POST');
            Map<String, Object> payload =
                new Map<String, Object>();

            payload.put('customerRecordId', cust.Id);
            payload.put('customerNumber', cust.Name);
            payload.put('firstName', cust.First_Name__c);
            payload.put('middleName', cust.Middle_Name__c);
            payload.put('lastName', cust.Last_Name__c);
            payload.put('email', cust.Email__c);
            payload.put('mobile', cust.Mobile__c);
            payload.put('gender', cust.Gender__c);
            payload.put('dateOfBirth', cust.Date_Of_Birth__c);
            payload.put('aadharNumber', cust.Aadhar_Number__c);
            payload.put('address', cust.Address__c);
            payload.put('city', cust.City__c);
            payload.put('state', cust.State__c);
            payload.put('country', cust.Country__c);
            payload.put('customerType', cust.Customer_Type__c);
            payload.put('customerStatus', cust.Customer_Status__c);
            payload.put('kycStatus', cust.KYC_Status__c);
            payload.put('annualIncome', cust.Annual_Income__c);
            payload.put('numberOfLoan', cust.Number_Of_Loan__c);
            payload.put('branchId', cust.Branch__c);

            req.setBody(JSON.serialize(payload));

            try {

                HttpResponse res = http.send(req);

                System.debug('Status Code: '
                    + res.getStatusCode());

                System.debug('Response Body: '
                    + res.getBody());

            } catch(Exception e) {

                System.debug('Webhook Error: '
                    + e.getMessage());
            }
        }
    }
}