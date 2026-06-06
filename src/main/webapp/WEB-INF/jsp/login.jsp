<!DOCTYPE html>
<html>
<head>
    <title>Customer Support Login</title>
    <link rel="stylesheet" type="text/css" href="<c:url value='/css/design.css'/>">
</head>
<body>

<div class="login-container">
    <h2>Customer Support Login</h2>

    <c:if test="${param.error != null}">
        <div class="alert alert-error">
            Login failed. Please verify your username and password.
        </div>
    </c:if>

    <c:if test="${param.logout != null}">
        <div class="alert alert-success">
            You have been successfully logged out.
        </div>
    </c:if>

    <form action="login" method="POST">
        <div class="form-group">
            <label for="username">Username</label>
            <input type="text" id="username" name="username" class="form-control" autocomplete="username" required/>
        </div>

        <div class="form-group">
            <label for="password">Password</label>
            <input type="password" id="password" name="password" class="form-control" autocomplete="current-password" required/>
        </div>

        <div class="checkbox-group">
            <input type="checkbox" id="remember-me" name="remember-me"/>
            <label for="remember-me">Remember me on this device</label>
        </div>

        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>

        <button type="submit" class="btn btn-primary">Log In</button>
    </form>
    <p>No account ?<a href="<c:url value='/create'/>" >SIGN UP</a> here</p>
</div>

</body>
</html>