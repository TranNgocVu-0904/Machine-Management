<%@ page import="machinemanagement.model.Machine" %>
<%@ page import="machinemanagement.model.Spare_Part" %>
<%@ page import="java.util.Map" %>
<%@ page import="java.util.HashMap" %>
<%@ page import="java.util.List" %>

<%
    String task = request.getParameter("task");
    
    //Make sure there is always a task to handle the logic.
    if (task != null)
    {
        session.setAttribute("task", task);
    } 
    else 
    {
        task = (String) session.getAttribute("task");
    }

    Machine currentMachine = (Machine) session.getAttribute("currentMachine");

    String result = "";

    Map<String, Machine> machines = (Map<String, Machine>) session.getAttribute("machines");

    if (machines == null) 
    {
        machines = new HashMap<>();

        session.setAttribute("machines", machines);
    }

    if ("create".equals(task)) 
    {
        String name = request.getParameter("machineName");

        if (machines.containsKey(name)) 
        {
            // If the machine already exists, return to step2.jsp with error message
            session.setAttribute("error", "Machine name already exists. Please enter a different name.");

            response.sendRedirect("step2.jsp?task=create");

            return;
        }

        Machine newMachine = new Machine(name);

        machines.put(name, newMachine);

        session.setAttribute("currentMachine", newMachine);
        
        result = "Machine " + name + " has been created and selected!!!";
    }


    else if ("change".equals(task))
    {
        String name = request.getParameter("machineName");

        Machine selectedMachine = machines.get(name);

        if (selectedMachine != null) 
        {
            session.setAttribute("currentMachine", selectedMachine);

            result =  "Switching to machine: " + name;
        } 
        else 
        {
            result = "No machine in the list. Please add sone machines!!!" ;
        }
    }
 
    else if (currentMachine == null) 
    {
        result = "No machine has been selected. So this task cannot be performed.";
    } 
    else
    {
        switch (task) 
        {
            case "search":
            {
                String searchName = request.getParameter("partName");

                boolean found = false;

                for (Spare_Part part : currentMachine.getAllSpareParts())
                {
                    if (part.getName().equalsIgnoreCase(searchName)) 
                    {
                        result += part.toString() + "<br>";

                        found = true;
                    }
                }

                if (!found) result = "No spare parts found.";

                break;
            }
            case "add":
            {
                int newPartNumber = Integer.parseInt(request.getParameter("partNumber"));

                String newPartName = request.getParameter("partName");

                long newPrice = Long.parseLong(request.getParameter("price"));

                boolean exists = false;

                for (Spare_Part part : currentMachine.getAllSpareParts())
                {
                    if (part.getParticular_number() == newPartNumber) 
                    {
                        exists = true;

                        break;
                    }
                }
            
                if (exists) 
                {
                    session.setAttribute("error", "Spare part number already exists. Please enter a different number.");

                    response.sendRedirect("step2.jsp?task=add");
                    
                    return;
                } 
                else
                {
                    currentMachine.addSparePart(newPartName, newPartNumber, newPrice);

                    result = "Spare part added successfully.";
                }

                break;

            } 

            case "updatePrice":
            {
                int partNumToUpdate = Integer.parseInt(request.getParameter("partNumber"));
                
                long newPrice = Long.parseLong(request.getParameter("newPrice"));

                // Check existence before calling update
                boolean exists = false;
                
                for (Spare_Part part : currentMachine.getAllSpareParts())
                {
                    if (part.getParticular_number() == partNumToUpdate) 
                    {
                        exists = true;
                        
                        break;
                    }
                }

                if (exists) 
                {
                    currentMachine.updateSparePartPrice(partNumToUpdate, newPrice);
                    
                    result = "Spare part price updated successfully.";
                } 
                else 
                {
                    session.setAttribute("error", "Spare part number is not found. Please enter a valid particular number.");
                    
                    response.sendRedirect("step2.jsp?task=updatePrice");
                    
                    return;
                }

            break;

            }

            case "showAll":
            {
                List<Spare_Part> parts = currentMachine.getAllSpareParts();

                if (parts.isEmpty()) 
                {
                    result = "No spare parts available.";
                } 
                else
                {
                    for (Spare_Part part : parts) 
                    {
                        result += part.toString() + "<br>";
                    }
                }
                break;
            }
            
            default:
            {
                result = "Invalid action.";
            }
        }
    }
%>

<html>

<head><title>Result | Machine And Spare Parts Management</title></head>

<body>
    
    <%
        // Current achine has been updated after processing the logic above
        currentMachine = (Machine) session.getAttribute("currentMachine");
    %>

    <% if (currentMachine != null) { %>
    
        <h2>Currently selected machine: <strong><%= currentMachine.getName() %></strong></h2>
        
    <% } else { %>
    
        <h2 style="color:red;">No machine is selected.</h2>
    <% } %>


<h2>Result</h2>

<p><%= result %></p>

<br>

    <hr>

    <h3>Select your next task:</h3>
    
    <form action="step2.jsp" method="get">
        
        <select name="task" required>
            
            <option value="create">Create new machine</option> 
            
            <option value="change">Choose another machine</option>
            
            <option value="search">Find spare part by name</option>
            
            <option value="add">Add new spare part</option>
            
            <option value="updatePrice">Update spare part price</option>
            
        </select>
        <input type="submit" value="Continue">
    </form>
    
    <h4>Or:</h4>
    
    <form action="step3.jsp" method="get" style="margin-top:10px;">
        
        <input type="hidden" name="task" value="showAll" />
        <input type="submit" value="Show all spare parts of this machine" />
    
    </form>
 
    <br>

<a href="step1.jsp">Back to main page</a>

</body>

</html>