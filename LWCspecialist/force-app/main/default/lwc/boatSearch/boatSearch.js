import { LightningElement ,api} from 'lwc';
import { NavigationMixin } from 'lightning/navigation';
 // imports
export default class BoatSearch extends NavigationMixin(LightningElement) {
    @api boat;
    isLoading = false;
    handleNewBoat() {
        this[NavigationMixin.Navigate]({
            type: 'standard__objectPage',
            attributes: {
            objectApiName: 'Boat__c',
            actionName: 'new'
            }
        });
    }
    // Handles loading event
    handleLoading() { }

    // Handles done loading event
    handleDoneLoading() { }

    // Handles search boat event
    // This custom event comes from the form
    searchBoats(event) { }

    createNewBoat() { }
}
