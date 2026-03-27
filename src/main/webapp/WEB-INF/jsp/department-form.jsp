<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<html>
<head>
    <title>${title}</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 30px; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 6px; }
        input[type=text] { width: 400px; padding: 8px; }
        button, a {
            padding: 8px 12px;
            text-decoration: none;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        button { background: #1976d2; color: white; }
        a { background: #757575; color: white; }
    </style>
</head>
<body>
<h2>${title}</h2>

<form:form method="post" action="${pageContext.request.contextPath}${formAction}" modelAttribute="department">
    <div class="form-group">
        <label>Nombre</label>
        <form:input path="departmentName" type="text" />
    </div>

    <div class="form-group">
        <label>Dirección</label>
        <form:input path="departmentAddress" type="text" />
    </div>

    <div class="form-group">
        <label>Código</label>
        <form:input path="departmentCode" type="text" />
    </div>

    <button type="submit">Guardar</button>
    <a href="${pageContext.request.contextPath}/departments">Cancelar</a>
</form:form>
</body>
</html>
