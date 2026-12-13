import { LightningElement } from 'lwc';

export default class LogIn extends LightningElement {
    username = '';
    password = '';
    message = '';

    handleUsername(event) {
        this.username = event.target.value;
    }

    handlePassword(event) {
        this.password = event.target.value;
    }

    handleLogin() {
        if (
            this.username === 'admin' &&
            this.password === 'admin123'
        ) {
            this.message = 'Login Successful';
        } else {
            this.message = 'Invalid Username or Password';
        }
    }
}
