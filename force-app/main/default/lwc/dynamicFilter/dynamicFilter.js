import { LightningElement } from 'lwc';

import getObjects from '@salesforce/apex/DynamicFilterController.getObjects';
import getFields from '@salesforce/apex/DynamicFilterController.getFields';

export default class DynamicFilter extends LightningElement {

    objectOptions = [];
    fieldOptions = [];

    selectedObject;
    selectedField;
    searchValue;

    connectedCallback() {

        getObjects()
            .then(result => {

                this.objectOptions =
                    result.map(obj => ({
                        label: obj,
                        value: obj
                    }));

            });
    }

    handleObjectChange(event) {

        this.selectedObject = event.detail.value;

        getFields({
            objectName: this.selectedObject
        })
        .then(result => {

            this.fieldOptions =
                result.map(field => ({
                    label: field,
                    value: field
                }));

        });
    }

    handleFieldChange(event) {
        this.selectedField = event.detail.value;
    }

    handleValueChange(event) {
        this.searchValue = event.target.value;
    }
}