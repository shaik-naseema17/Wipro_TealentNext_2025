<%@ page import="com.auction.BidBean" %> <% BidBean bid = (BidBean)
request.getAttribute("bid"); %>
<!DOCTYPE html>
<html>
  <head>
    <title>Bid Submitted</title>
  </head>
  <body>
    <h2>Bid Submitted</h2>
    <p>
      Your bid is now active. If your bid is successful, you will be notified
      within 24 hours of the close of bidding.
    </p>
    <h3><%= bid.getItemName() %></h3>
    <p>Item ID: <%= bid.getItemId() %></p>
    <p>Name: <%= bid.getYourName() %></p>
    <p>Email Address: <%= bid.getEmail() %></p>
    <p>Bid Price: Rs <%= bid.getAmountBid() %></p>
    <p>Auto-increment price: <%= bid.isAutoIncrement() %></p>
  </body>
</html>
