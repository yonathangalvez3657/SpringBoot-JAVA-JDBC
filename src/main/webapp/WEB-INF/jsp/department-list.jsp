<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<html>
<head>
    <title>Lista de departamentos</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 30px; }
        table { border-collapse: collapse; width: 100%; }
        th, td { border: 1px solid #ccc; padding: 10px; text-align: left; }
        a.btn {
            padding: 8px 12px;
            background: #1976d2;
            color: white;
            text-decoration: none;
            border-radius: 4px;
        }
        a.delete { background: #d32f2f; }
    </style>
</head>
<body>
<h2>Departamentos</h2>

<p>
    <a class="btn" href="${pageContext.request.contextPath}/departments/new">Nuevo departamento</a>
</p>

<table>
    <thead>
    <tr>
        <th>ID</th>
        <th>Nombre</th>
        <th>Dirección</th>
        <th>Código</th>
        <th>Acciones</th>
    </tr>
    </thead>
    <tbody>
    <c:forEach items="${departments}" var="dep">
        <tr>
            <td>${dep.departmentId}</td>
            <td>${dep.departmentName}</td>
            <td>${dep.departmentAddress}</td>
            <td>${dep.departmentCode}</td>
            <td>
                <a class="btn" href="${pageContext.request.contextPath}/departments/edit/${dep.departmentId}">Editar</a>
                <a class="btn delete" href="${pageContext.request.contextPath}/departments/delete/${dep.departmentId}"
                   onclick="return confirm('¿Desea eliminar este registro?');">Eliminar</a>
            </td>
        </tr>
    </c:forEach>
    </tbody>
</table>
</body>
</html>
