<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<html>
<head>
    <title>Registro Estudiante</title>
</head>
<body>
    <h1>Formulario de Estudiante</h1>
    <form action="response.jsp" method="GET">
        Nombre: <input type="text" name="name" /><br/>
        Fecha de nacimiento (YYYY-MM-DD): 
        <input type="text" name="birthdate" /><br/>
        <input type="submit" value="Enviar" />
    </form>
</body>
</html>
