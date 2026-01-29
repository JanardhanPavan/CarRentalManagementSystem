<%@ page import="java.util.List, java.util.ArrayList" %>
<%@page import="CarRent.Car"%>
<%@page import="java.util.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Available Cars</title>
    <style>
        /* Global Styles */
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #1e3c72, #2a5298);
            color: #fff;
            margin: 0;
            padding: 20px;
            min-height: 100vh;
        }

        /* Heading */
        h1 {
            text-align: center;
            font-size: 3em;
            text-transform: uppercase;
            background: linear-gradient(45deg, #ff416c, #ff4b2b);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            animation: glow 2s infinite alternate;
        }

        /* Container holding all car cards */
        .car-container {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 20px;
            padding: 20px;
        }

        /* Individual Car Card */
        .car-card {
            background: rgba(255, 255, 255, 0.05);
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 15px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.6);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            backdrop-filter: blur(10px);
        }

        .car-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 12px 25px rgba(0, 0, 0, 0.8);
        }

        /* Car Content */
        .car-content {
            padding: 20px;
            text-align: center;
        }

        /* Car Info */
        .car-info {
            margin: 10px 0;
            font-size: 1.2em;
        }

        /* Form Styling */
        form {
            margin-top: 15px;
            display: flex;
            flex-direction: column;
            gap: 10px;
            align-items: center;
        }

        input[type="text"], input[type="date"] {
            width: 80%;
            padding: 10px;
            border: 1px solid #fff;
            border-radius: 8px;
            background: rgba(255, 255, 255, 0.1);
            color: #fff;
            transition: background 0.3s ease, border 0.3s ease;
        }

        input[type="text"]:focus, input[type="date"]:focus {
            background: rgba(255, 255, 255, 0.2);
            border-color: #ff416c;
            outline: none;
        }

        button {
            padding: 12px 25px;
            border: none;
            border-radius: 50px;
            background: linear-gradient(45deg, #ff416c, #ff4b2b);
            color: #fff;
            font-weight: bold;
            cursor: pointer;
            transition: background 0.3s ease, transform 0.3s ease;
        }

        button:hover {
            background: linear-gradient(45deg, #ff4b2b, #ff416c);
            transform: scale(1.05);
        }

        /* Animations */
        @keyframes glow {
            from {
                text-shadow: 0 0 5px #ff416c, 0 0 10px #ff4b2b;
            }
            to {
                text-shadow: 0 0 20px #ff416c, 0 0 30px #ff4b2b;
            }
        }

        /* Responsive tweaks */
        @media (max-width: 600px) {
            h1 {
                font-size: 2em;
            }
            input[type="text"], input[type="date"] {
                width: 100%;
            }
        }
    </style>
</head>
<body>
    <h1>AVAILABLE CARS FOR RENT</h1>
    <div class="car-container">
        <% 
            List<Car> carlist = (List<Car>) request.getAttribute("carlist");
            for(Car c : carlist) {
        %>
        <div class="car-card">
            <div class="car-content">
                <div class="car-info"><strong>Car ID:</strong> <%= c.getCarid() %></div>
                <div class="car-info"><strong>Car Name:</strong> <%= c.getCarname() %></div>
                <div class="car-info"><strong>Car Model:</strong> <%= c.getCarmodel() %></div>
                <form action="bookcar" method="post">
                    <input type="text" name="carid" value="<%= c.getCarid() %>" readonly>
                    <input type="text" name="username" placeholder="Enter your Username" required>
                    <input type="date" name="sdate" placeholder="Start Date" required>
                    <input type="date" name="edate" placeholder="End Date" required>
                    <button type="submit">Book This Car</button>
                </form>
            </div>
        </div>
        <% } %>
    </div>
</body>
</html>
