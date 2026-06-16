<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
    <head>
        <title>UCSY Library Login</title>

        <!-- icon -->
        <link href="./accessories/img/logo-bg-removed.png" rel="icon" type="icon/png" />

        <!-- custom css 1 -->
        <link href="./css/registration.css" rel="stylesheet" type="text/css" />

    </head>
    <body>

        <div class="container">

            <div class="sub-container">

                <div class="logo-container">
                    <img src="./accessories/img/logo-bg-removed.png" alt="ucsy-logo" />
                    <p>eLibrary <span>of</span> University <span>of</span> Computer Studies, Yangon</p>
                </div>

            </div>

            <form class="form-container" action="${pageContext.request.contextPath}/SigninHandler" method="post">

                <h1>Login</h1>


                <div class="form-group">
                    <input type="text" name="email" id="email" class="form-control email-inputs" placeholder=" " autocomplete="false" />
                    <label class="form-label email-lables" for="email">Email</label>
                </div>


                <div class="form-group">
                    <input type="password" name="password" id="password" class="form-control password-inputs" placeholder=" " autocomplete="false" />
                    <img src="./accessories/icon/visibility.png" class="visibility" alt="visible" />
                    <label class="form-label password-lables" for="password">Password</label>
                </div>

                <div class="btn-group">
                    <input type="submit" name="btn" id="login" class="btn login-btn" value="Login" />
                    <small id="toSignUp" class="suggestion">Already Have an Account? <a href="./signup.jsp" >Sign Up</a></small>
                </div>
            </form>

        </div>

        <script src="./js/registration.js" type="text/javascript"></script>
    </body>
</html>