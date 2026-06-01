<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
<html>
<head>
    <title>${lecture.title}</title>
    <style>
        body {
            font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, 'Helvetica Neue', Arial, sans-serif;
            background-color: #0f172a;
            color: #e2e8f0;
            margin: 0;
            padding: 2rem;
        }
        .container {
            max-width: 800px;
            margin: 0 auto;
            background-color: #1e293b;
            padding: 2rem;
            border-radius: 8px;
        }
        h1, h2 {
            text-align: center;
            color: #f8fafc;
            border-bottom: 1px solid #334155;
            padding-bottom: 1rem;
            margin-bottom: 2rem;
        }
        .lecture-summary {
            font-size: 1.1rem;
            color: #cbd5e1;
            line-height: 1.6;
            margin-bottom: 2rem;
            background-color: #334155;
            padding: 1.5rem;
            border-radius: 6px;
        }
        .controls {
            text-align: center;
            margin-bottom: 2rem;
        }
        .nav-btn {
            background-color: #334155;
            color: #e2e8f0;
            padding: 0.75rem 1.5rem;
            border-radius: 6px;
            text-decoration: none;
            font-weight: 500;
            transition: background-color 0.3s, transform 0.2s;
            display: inline-block;
            margin: 0 0.5rem;
        }
        .nav-btn:hover {
            background-color: #475569;
            transform: translateY(-2px);
        }
        .download-btn {
            background-color: #166534;
        }
        .download-btn:hover {
            background-color: #15803d;
        }
        .comment-section {
            margin-top: 3rem;
        }
        .comment {
            background-color: #334155;
            padding: 1rem;
            border-radius: 6px;
            margin-bottom: 1rem;
            border-left: 3px solid #38bdf8;
        }
        .comment-meta {
            font-size: 0.9rem;
            color: #94a3b8;
            margin-bottom: 0.5rem;
        }
        .comment-text {
            color: #cbd5e1;
        }
        textarea {
            width: 100%;
            padding: 0.75rem;
            border-radius: 6px;
            border: 1px solid #475569;
            background-color: #334155;
            color: #e2e8f0;
            font-size: 1rem;
            min-height: 80px;
            box-sizing: border-box;
        }
        .submit-btn {
            padding: 0.75rem 1.5rem;
            border: none;
            border-radius: 6px;
            background-color: #38bdf8;
            color: #0f172a;
            font-weight: bold;
            cursor: pointer;
            transition: background-color 0.3s;
            margin-top: 1rem;
        }
        .submit-btn:hover {
            background-color: #7dd3fc;
        }
    </style>
</head>
<body>
<div class="container">
    <h1>${lecture.title}</h1>
    <div class="controls">
        <a href="<c:url value='/'/>" class="nav-btn">🏠 返回首页</a>
        <a href="${lecture.notesUrl}" class="nav-btn download-btn" target="_blank">📄 下载笔记</a>
    </div>
    <p class="lecture-summary">${lecture.summary}</p>

    <div class="comment-section">
        <form:form method="POST" modelAttribute="Lecture">
            <form:label path="title">Lecture Title</form:label><br/>
            <form:errors path="title" cssClass="error" />
            <form:input type="text" path="title"/><br/><br/>

            <form:label path="summary"></form:label><br/>
            <form:errors path="summary" cssClass="error"/>
            <form:input type="textarea" rows="5" cols="30" path="summary"/><br/><br/>

            <input type="submit" value="Add lecture"/>
        </form:form>
    </div>
</div>
</body>
</html>