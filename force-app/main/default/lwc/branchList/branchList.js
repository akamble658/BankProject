import { LightningElement , wire} from 'lwc';
import getBranches from '@salesforce/apex/BranchController.getBranches';

  const COLUMNS = [
        {label:'Name', fieldName:'Name'},
        {label:'Branch Code', fieldName:'Branch_Code__c'},
        {label:'Address', fieldName:'Address__C'},
        {label:'State', fieldName:'State__c'},
        {label:'Phone',fieldName:'Phone__c'}
    ];
export default class BranchList extends LightningElement {

  columns = COLUMNS;
  branches =[];
    @wire(getBranches)
    wiredBranch({data, error}){
        if(data){
            this.branches = data;
        }
        else if(error){
            console.error(error);
        }
    }
}