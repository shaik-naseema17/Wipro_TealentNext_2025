<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
      xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<xsl:output method="html" indent="yes"/>

<xsl:template match="/">
<html>
<head>
    <title>Mobile Phone Sales Summary</title>
    <style>
        table {
            width: 90%;
            border-collapse: collapse;
            margin: 20px auto;
            font-family: Arial;
        }
        th, td {
            border: 1px solid black;
            padding: 8px;
            text-align: center;
        }
        th {
            background-color: lightblue;
        }
        .red {
            color: red;
            font-weight: bold;
        }
        h2 {
            text-align: center;
            font-family: Arial;
        }
    </style>
</head>
<body>
    <h2>Mobile Phone Sales Summary</h2>
    <table>
        <tr>
            <th>ModelID</th>
            <th>Model Name</th>
            <th>Brand</th>
            <th>Price</th>
            <th>Color</th>
            <th>SIM Size</th>
            <th>Memory</th>
            <th>Camera</th>
            <th>Touch Screen</th>
            <th>Number Sold</th>
            <th>Store Name</th>
        </tr>
        <xsl:for-each select="MobileSales/Mobile">
            <tr>
                <td><xsl:value-of select="ModelID"/></td>
                <td><xsl:value-of select="ModelName"/></td>
                <td><xsl:value-of select="Brand"/></td>
                <td><xsl:value-of select="Price"/></td>
                <td><xsl:value-of select="Color"/></td>
                <td><xsl:value-of select="SIMSize"/></td>
                <td><xsl:value-of select="Memory"/></td>
                <td><xsl:value-of select="Camera"/></td>
                <td><xsl:value-of select="TouchScreen"/></td>
                <td>
                    <xsl:choose>
                        <xsl:when test="NoSold &gt; 10">
                            <span class="red"><xsl:value-of select="NoSold"/></span>
                        </xsl:when>
                        <xsl:otherwise>
                            <xsl:value-of select="NoSold"/>
                        </xsl:otherwise>
                    </xsl:choose>
                </td>
                <td><xsl:value-of select="StoreName"/></td>
            </tr>
        </xsl:for-each>
    </table>
</body>
</html>
</xsl:template>

</xsl:stylesheet>
