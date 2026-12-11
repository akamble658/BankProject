import { LightningElement } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

export default class CustomerForm extends LightningElement {

    handleSuccess(event) {

        this.dispatchEvent(
            new ShowToastEvent({
                title: 'Success',
                message: 'Customer Created Successfully',
                variant: 'success'
            })
        );

        console.log('Customer Id : ' + event.detail.id);
    }
}