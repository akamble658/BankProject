import { LightningElement, track } from 'lwc';
import createServiceRequest from '@salesforce/apex/ServiceRequestController.CreateServiceRequest';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

export default class ServiceRequestForm extends LightningElement {

    customerId;
    subject = '';
    description = '';
    priority = 'Low';

    priorityOptions = [
        { label: 'Low', value: 'Low' },
        { label: 'Medium', value: 'Medium' },
        { label: 'High', value: 'High' }
    ];

    handleCustomerChange(event) {
        this.customerId = event.detail.recordId;
    }

    handleSubjectChange(event) {
        this.subject = event.target.value;
    }

    handleDescriptionChange(event) {
        this.description = event.target.value;
    }

    handlePriorityChange(event) {
        this.priority = event.detail.value;
    }

    handleSubmit() {
        createServiceRequest({
            customerId: this.customerId,
            subject: this.subject,
            description: this.description,
            priority: this.priority
        })
        .then(result => {
            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Success',
                    message: 'Service Request Created. Id: ' + result,
                    variant: 'success'
                })
            );
        })
        .catch(error => {
            console.error(error);
        });
    }
}