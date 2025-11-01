\# 💰 JSP Currency Converter



This is a simple server-side currency converter application built using JavaServer Pages (JSP). It allows a user to input an amount in Indian Rupees (INR) and convert it to one of four major foreign currencies by fetching real-time exchange rates from an external API.







\## ✨ Features



\* \*\*Technology Stack:\*\* Built primarily with JSP (JavaServer Pages), utilizing embedded Java code (scriptlets).

\* \*\*Real-time Data:\*\* Fetches up-to-date exchange rates using the \[ExchangeRate-API](https://www.exchangerate-api.com/) via standard Java networking libraries (`HttpURLConnection`).

\* \*\*Simple UI:\*\* Clean, modern, and responsive user interface implemented with HTML and CSS.



\## ⚙️ Prerequisites



To run this project locally, you must have a Java Servlet Container installed.



\* \*\*JDK (Java Development Kit)\*\*

\* \*\*Apache Tomcat\*\* (Recommended) or another compatible server (e.g., Eclipse Jetty, WildFly).



\## 🚀 How to Run Locally



1\.  \*\*Download/Clone the Repository:\*\*

&nbsp;   ```bash

&nbsp;   git clone \[https://github.com/VeduMhatre/Currency-Converter---Web-App.git](https://github.com/VeduMhatre/Currency-Converter---Web-App.git)

&nbsp;   cd Currency-Converter---Web-App

&nbsp;   ```

2\.  \*\*Deploy to Tomcat:\*\*

&nbsp;   \* Locate the \*\*webapps\*\* directory inside your Apache Tomcat installation folder.

&nbsp;   \* Create a new folder inside `webapps` (e.g., `CurrencyApp`).

&nbsp;   \* Place the `index.jsp` file directly inside this new folder (`webapps/CurrencyApp/index.jsp`).



3\.  \*\*Start Tomcat:\*\*

&nbsp;   \* Start your Tomcat server (usually via a startup script in the `bin` folder).



4\.  \*\*Access the Application:\*\*

&nbsp;   \* Open your web browser and navigate to the following URL:

&nbsp;       ```

&nbsp;       http://localhost:8080/CurrencyApp/index.jsp 

&nbsp;       ```

&nbsp;   \*(Note: The port `8080` is the default Tomcat port and might vary based on your configuration.)\*



\## 🛠️ Implementation Details



The core logic is contained within the `index.jsp` file:



\* The JSP scriptlet block (`<% %>`) handles the form submission and the Java logic.

\* It establishes an `HttpURLConnection` to the `open.er-api.com` endpoint for INR.

\* It parses the JSON response data using a \*\*Regular Expression (`java.util.regex.\*`)\*\* to safely extract the conversion rate for the selected target currency (USD, GBP, SGD, or AUD).

\* The final calculated result is displayed in the output box.

