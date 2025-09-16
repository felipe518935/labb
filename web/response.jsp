<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="java.time.LocalDate" %>

<html>
<body>
    <!-- Usamos el JavaBean -->
    <jsp:useBean id="student" class="org.mypackage.student.StudentHandler" scope="session" />
    <jsp:setProperty name="student" property="name" param="name"/>
    <jsp:setProperty name="student" property="birthdate" 
        value="<%= LocalDate.parse(request.getParameter("birthdate")) %>" />

    <!-- Reloj -->
    <jsp:useBean id="clock" class="java.util.Date" scope="request" />
    <c:set var="hour" value="${clock.hours}" />

    <c:choose>
        <c:when test="${hour lt 12}">
            <h2>Buenos días, <jsp:getProperty name="student" property="name"/>!</h2>
        </c:when>
        <c:when test="${hour lt 19}">
            <h2>Buenas tardes, <jsp:getProperty name="student" property="name"/>!</h2>
        </c:when>
        <c:otherwise>
            <h2>Buenas noches, <jsp:getProperty name="student" property="name"/>!</h2>
        </c:otherwise>
    </c:choose>

    <p>Tu edad es: ${student.age} años</p>
</body>
</html>
