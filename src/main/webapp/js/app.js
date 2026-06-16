// console.log(eyeIcon);
// console.log(confirmPassword);


eyeIcons.forEach( eyeIcon => {

    eyeIcon.addEventListener("click", event => {

        // console.log(event.target.src);

        if( event.target.src.includes("/visibility") ) {

            event.target.src = "./accessories/icon/invisibility.png";

            event.target.previousElementSibling.type = "text";
        }else{
            
            event.target.src = "./accessories/icon/visibility.png";

            event.target.previousElementSibling.type = "password";
        }

    });
} );