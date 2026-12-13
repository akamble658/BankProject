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

    handleLogin() {
        this.currentPage = 'login';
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

    get isLogin() {
        return this.currentPage === 'login';
    }

    showEMIPopup = false;
    loanAmount = 0;
    interestRate = 0;
    tenure = 0;

    emi;
    totalInterest;
    totalAmount;

    handleEMIClick() {
        this.showEMIPopup = true;
    }

    closePopup() {
        this.showEMIPopup = false;
    }

    handleLoanAmount(event) {
        this.loanAmount = event.target.value;
    }

    handleInterestRate(event) {
        this.interestRate = event.target.value;
    }

    handleTenure(event) {
        this.tenure = event.target.value;
    }

    calculateEMI() {

        const P = Number(this.loanAmount);
        const R = Number(this.interestRate) / 12 / 100;
        const N = Number(this.tenure) * 12;

        const emiAmount =
            (P * R * Math.pow(1 + R, N)) /
            (Math.pow(1 + R, N) - 1);

        const totalPayment = emiAmount * N;
        const interest = totalPayment - P;

        this.emi = emiAmount.toFixed(2);
        this.totalInterest = interest.toFixed(2);
        this.totalAmount = totalPayment.toFixed(2);
    }
    
}