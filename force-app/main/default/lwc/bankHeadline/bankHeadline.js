import { LightningElement } from 'lwc';
import IndianBank from '@salesforce/resourceUrl/IndianBank';

export default class BankHeadline extends LightningElement {

    logo = IndianBank;

    currentPage = 'home';

    // Navigation Handlers

    handleHome() {
        this.currentPage = 'home';
    }

    handleBranches() {
        this.currentPage = 'branches';
    }

    handleAccounts() {
        this.currentPage = 'accounts';
    }

    handleLoans() {
        this.currentPage = 'loans';
    }

    handleCards() {
        this.currentPage = 'cards';
    }

    handleServiceRequests() {
        this.currentPage = 'serviceRequest';
    }

    handleAboutUs() {
        this.currentPage = 'aboutUs';
    }

    handleInterestCalculator() {
        this.currentPage = 'interestCalculator';
    }

    handleInternetBanking() {
        this.currentPage = 'internetBanking';
    }

    handleDmatAccount() {
        this.currentPage = 'dmatAccount';
    }

    // Getters

    get isHome() {
        return this.currentPage === 'home';
    }

    get isBranches() {
        return this.currentPage === 'branches';
    }

    get isAccounts() {
        return this.currentPage === 'accounts';
    }

    get isLoans() {
        return this.currentPage === 'loans';
    }

    get isCards() {
        return this.currentPage === 'cards';
    }

    get isServiceRequest() {
        return this.currentPage === 'serviceRequest';
    }

    get isAboutUs() {
        return this.currentPage === 'aboutUs';
    }

    get isInterestCalculator() {
        return this.currentPage === 'interestCalculator';
    }

    get isInternetBanking() {
        return this.currentPage === 'internetBanking';
    }

    get isDmatAccount() {
        return this.currentPage === 'dmatAccount';
    }
}