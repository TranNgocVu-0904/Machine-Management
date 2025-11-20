<%@ page import="machinemanagement.model.Machine" %>
<%@ page import="java.util.Map" %>
<%@ page import="java.util.HashMap" %>

<%
    String task = request.getParameter("task");

    session.setAttribute("task", task);

    Map<String, Machine> machines = (Map<String, Machine>) session.getAttribute("machines");

    if (machines == null)
    {
        machines = new HashMap<>();

        session.setAttribute("machines", machines);
    }

    String displayTask = "";

    switch (task) 
    {
        case "create":

            displayTask = "Create A New Machine";

            break;

        case "change":

            displayTask = "Switch To An Existing Machine";

            break;

        case "search":

            displayTask = "Search Spare Part By Name";

            break;

        case "add":

            displayTask = "Add A New Spare Part";

            break;

        case "updatePrice":

            displayTask = "Update Spare Part Price";

            break;

        default:

            displayTask = "Unknown Task";
    }
%>

<html>

<head><title>Processing | Machine And Spare Parts Management</title></head>

<body>

<h2><%= displayTask %></h2>

<p>Please provide the required information below:</p>

<%
    // Display errors if any
    String error = (String) session.getAttribute("error");
    
    if (error != null) {
%>
    <p style="color:red;"><b><%= error %></b></p>
<%
        session.removeAttribute("error"); // Clear errors after display
    }
%>

<form action="step3.jsp" method="post">

<%
    switch (task) {
        case "create":
%>
            Machine name: <input type="text" name="machineName" required><br><br>
<%
            break;

        case "change":
%>
            Select machine:

            <select name="machineName" required>
                <%
                    if (!machines.isEmpty()) {

                        for (String machineName : machines.keySet()) {
                %>
                            <option value="<%= machineName %>"><%= machineName %></option>
                <%
                        }
                    } else {
                %>
                            <option disabled selected>No machines available</option>
                <%
                    }
                %>

            </select><br><br>
<%
            break;

        case "search":
%>
            Spare Part name: <input type="text" name="partName" required><br><br>
<%
            break;

        case "add":
%>
            Spare Part name: <input type="text" name="partName" required><br>

            Particular number: <input type="number" name="partNumber" required><br>

            Price: <input type="number" name="price" required><br><br>
<%
            break;

        case "updatePrice":
%>
            Particular number: <input type="number" name="partNumber" required><br>

            New price: <input type="number" name="newPrice" required><br><br>
<%
            break;

        default:
%>
            <input type="hidden" name="noInput" value="true">
<%
    }
%>

<input type="submit" value="Continue">

</form>

<br><a href="step1.jsp">Back to main page</a>

</body>
</html>