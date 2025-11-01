<%@ page import="java.io.BufferedReader" %>
<%@ page import="java.io.InputStreamReader" %>
<%@ page import="java.net.HttpURLConnection" %>
<%@ page import="java.net.URL" %>
<%@ page import="java.util.regex.*" %>
<html>
<head>
    <title>Currency Converter</title>
	<style>
		body{
			font-family: 'Arial', sans-serif;
			margin: 0;
			padding: 0;
			display: flex;
			flex-direction: column;
			align-items: center;
			min-height: 100vh;
			/* Applying the new light background color */
			background-color: #80c2c0;
		}
		.col{
			margin-top: 30px;
			padding: 25px;
			background-color: #ffffff;
			border-radius: 12px;
			box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
			width: 90%;
			max-width: 400px;
		}
		nav{
			background-color: #5d93b6;
			height: 50px;
			padding: 20px;
			font-size: 30px;
			font-family: Georgia, serif;
			margin-top: 18px;
			color: #001c4a;
			font-weight: bold;
			border-radius: 8px;
			text-align: center;
			width: 90%;
			max-width: 440px;
		}
		h2 {
			margin-top: 0;
			color: #001c4a;
			font-size: 1.5rem;
		}
		.currency-radio {
       		        width: 20px;
         		height: 20px;
			position: relative;
			vertical-align: middle;
			top: -3px;
			margin-right: 5px;

		}
		label {
			margin: 0 10px;
			font-size: 1.1rem;
			color: #333;
		}
		#bt{
			border-radius: 25px;
			width: 120px;
			height: 48px;
			border: none;
			font-size: 19px;
            background-color: #80c2c0;
			cursor: pointer;
			transition: background-color 0.3s ease, transform 0.1s ease;
			font-weight: bold;
			color: white;
			margin-top: 15px;
		}
		#bt:hover {
			background-color: #5d93b6;
		}
		#bt:active {
			transform: scale(0.98);
		}
		#in{
			font-size: 20px;
			text-align: center;
			width: 90%;
			max-width: 250px;
			height: 44px;
			border: 2px solid #ccc;
			border-radius: 8px;
			padding: 0 10px;
			box-sizing: border-box;
			margin-bottom: 20px;
		}
		#out{
			width: 90%;
			max-width: 250px;
			height: 44px;
			font-size: 20px;
			text-align: center;
			margin-top: 20px;
			border: 2px solid #5d93b6;
			border-radius: 8px;
			background-color: #e9f2f8;
			font-weight: bold;
			color: #001c4a;
			padding: 0 10px;
			box-sizing: border-box;
		}
	</style>
</head>
<body>
    <center>
	<nav> Currency Converter </nav>
	<div class="col">
        <form method="post">
            <input type="number" name="rs" id="in" placeholder="Enter Amount in INR" required min="0" step="any"/><br/>

            <h2>Select Target Currency</h2>
	<div style="display: flex; justify-content: space-around; margin-bottom: 20px;">
		<label class="la"><input type="radio" name="amt" value="USD" checked class="currency-radio"/> USD</label>
		<label ><input type="radio" name="amt" value="GBP" class="currency-radio"/> GBP</label>
		<label><input type="radio" name="amt" value="SGD" class="currency-radio"/> SGD</label>
		<label><input type="radio" name="amt" value="AUD" class="currency-radio"/> AUD</label>
	</div>

            <input type="submit" name="btn" id="bt" value="Convert"/><br/>
        </form>
	</div>

        <%
            if (request.getParameter("btn") != null) {
                try {
                    // Get input parameters
                    double amountInRs = Double.parseDouble(request.getParameter("rs"));
                    String targetCurrency = request.getParameter("amt");

                    // API endpoint using INR as base currency
                    URL url = new URL("https://open.er-api.com/v6/latest/INR");
                    HttpURLConnection conn = (HttpURLConnection) url.openConnection();
                    conn.setRequestMethod("GET");
                    conn.setRequestProperty("Accept", "application/json");

                    // Read API response
                    BufferedReader in = new BufferedReader(new InputStreamReader(conn.getInputStream()));
                    StringBuilder data = new StringBuilder();
                    String line;
                    while ((line = in.readLine()) != null) {
                        data.append(line);
                    }
                    in.close();
                    conn.disconnect();

                    // Extract rate using regex
                    String regex = "\"" + targetCurrency + "\":\\s*([0-9.]+)";
                    Pattern pattern = Pattern.compile(regex);
                    Matcher matcher = pattern.matcher(data.toString());

                    if (matcher.find()) {
                        double rate = Double.parseDouble(matcher.group(1));
                        double convertedAmount = amountInRs * rate;
                        String result = String.format("%.2f %s", convertedAmount, targetCurrency);
        %>
                        <input type="text" value="<%= result %>" id="out" readonly/><br/>
        <%
                    } else {
        %>
                        <p style="color:red; margin-top: 20px;">Currency rate for <%= targetCurrency %> not found in the response.</p>
        <%
                    }
                } catch (NumberFormatException e) {
        %>
                    <p style="color:red; margin-top: 20px;">Error: Please enter a valid numerical amount.</p>
        <%
                } catch (Exception e) {
                    // Log error to console for debugging
                    System.err.println("Conversion Error: " + e.getMessage());
        %>
                    <p style="color:red; margin-top: 20px;">An error occurred during API call or processing. Check server logs for details.</p>
        <%
                }
            }
        %>
    </center>
</body>
</html>
