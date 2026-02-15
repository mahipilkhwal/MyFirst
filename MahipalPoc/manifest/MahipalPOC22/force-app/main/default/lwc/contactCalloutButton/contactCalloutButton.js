import { LightningElement, api } from 'lwc';
import sendContactUpdate from '@salesforce/apex/ContactCalloutService.sendContactUpdate';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';


export default class ContactCalloutButton extends LightningElement {

    @api recordId;

    handleClick() {

        sendContactUpdate({ contactId: this.recordId })

        .then(() => {

            this.showToast('Success', 'Contact sent successfully', 'success');



        })

        .catch(error => {

            this.showToast('Error', error.body.message, 'error');

        });

    }

    showToast(title, message, variant){

        this.dispatchEvent(
            new ShowToastEvent({
                title,
                message,
                variant
            })
        );

    }
}
