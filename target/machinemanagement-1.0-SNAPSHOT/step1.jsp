<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%@ page import="machinemanagement.model.Machine" %>


<%
    String task = request.getParameter("task");

    if (task != null) 
    {
        session.setAttribute("task", task);

        if (task.equals("showAll")) 
        {
            response.sendRedirect("step3.jsp");

            return;
        }
         else 
        {
            response.sendRedirect("step2.jsp?task=" + task);
            
            return;
        }
    }
    
    Machine currentMachine = (Machine) session.getAttribute("currentMachine");
%>

<html>

<head><title>Home | Machine And Spare Parts Management</title></head>

<body>

<h1>Machine And Spare Parts Management</h1>

<% if (currentMachine != null) { %>

    <h2><strong>Currently selected machine:</strong> <%= currentMachine.getName() %></h2>

<% } else { %>

    <h2><strong style="color:red;">No machine is selected.</strong></h2>

<% } %>

<h3>Select the task:</h3>

<form action="step1.jsp" method="get">

    <select name="task" required>

        <option value="create">Create new machine</option>

        <option value="change">Choose another machine</option>

        <option value="search">Find spare part by name</option>

        <option value="add">Add new spare part</option>

        <option value="showAll">Show all spare parts</option>

        <option value="updatePrice">Update spare part price</option>

    </select>

    <input type="submit" value="Continue">

</form>

</body>

</html>