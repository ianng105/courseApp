<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Vote: ${Poll.question}</title>
    <link rel="stylesheet" type="text/css" href="<c:url value='/css/design.css'/>">
</head>
<body>

<div class="form-container poll-card">
    <h1>Question: ${Poll.question}</h1>
    <div class="controls">
        <a href="<c:url value='/'/>" class="nav-btn">Home</a>
    </div>
    <form:form method="POST" modelAttribute="Vote" cssClass="poll-form">
        <form:errors path="ch" cssClass="error alert alert-error" />

        <div class="poll-options-container">
            <label class="poll-option-row">
                <form:radiobutton path="ch" value="ch0" cssClass="poll-radio"/>
                <span class="option-text">${choices[0].choice}</span>
                <c:if test="${not empty choices[0].voted}">
                    <span class="voted-badge">${choices[0].voted}</span>
                </c:if>
            </label>

            <label class="poll-option-row">
                <form:radiobutton path="ch" value="ch1" cssClass="poll-radio"/>
                <span class="option-text">${choices[1].choice}</span>
                <c:if test="${not empty choices[1].voted}">
                    <span class="voted-badge">${choices[1].voted}</span>
                </c:if>
            </label>

            <label class="poll-option-row">
                <form:radiobutton path="ch" value="ch2" cssClass="poll-radio"/>
                <span class="option-text">${choices[2].choice}</span>
                <c:if test="${not empty choices[2].voted}">
                    <span class="voted-badge">${choices[2].voted}</span>
                </c:if>
            </label>

            <label class="poll-option-row">
                <form:radiobutton path="ch" value="ch3" cssClass="poll-radio"/>
                <span class="option-text">${choices[3].choice}</span>
                <c:if test="${not empty choices[3].voted}">
                    <span class="voted-badge">${choices[3].voted}</span>
                </c:if>
            </label>

            <label class="poll-option-row">
                <form:radiobutton path="ch" value="ch4" cssClass="poll-radio"/>
                <span class="option-text">${choices[4].choice}</span>
                <c:if test="${not empty choices[4].voted}">
                    <span class="voted-badge">${choices[4].voted}</span>
                </c:if>
            </label>
        </div>

        <div class="form-actions">
            <input type="submit" value="Cast Vote" />
        </div>
    </form:form>
</div>

</body>
</html>