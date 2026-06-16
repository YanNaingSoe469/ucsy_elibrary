confirmPassword.addEventListener("keyup", event => {

    let passwordValue = password.value;
    let confirmPasswordValue = event.target.value;

    if( passwordValue != confirmPasswordValue ) {

        event.target.style.borderBottomColor = "red";
    
    }else{

        event.target.style.borderBottomColor = "black";    
    }
});

password.addEventListener("keyup", event => {

    let passwordValue = confirmPassword.value;
    let confirmPasswordValue = event.target.value;

    if( passwordValue != confirmPasswordValue ) {

        confirmPassword.style.borderBottomColor = "red";
    
    }else{

        confirmPassword.style.borderBottomColor = "black";    
    }
});