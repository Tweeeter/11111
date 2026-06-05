<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<!-- XSL Template to transform XML into familiar HTML format -->
<xsl:template match="/">
  <html>
  <head>
      <title>Styled XML with XSLT</title>
  </head>
  <body>
      <h2 align="center">Student Information from XML</h2>
      <p align="center"><em>This data is dynamically rendered from XML using an XSL stylesheet.</em></p>
      
      <table border="1" align="center" cellpadding="10" cellspacing="0" bgcolor="#f2f2f2" width="60%">
          <tr bgcolor="#cccccc">
              <th>Student Name</th>
              <th>Course</th>
              <th>Year</th>
          </tr>
          
          <!-- Loop through all Student nodes -->
          <xsl:for-each select="school/student">
          <tr>
              <td><xsl:value-of select="name"/></td>
              <td align="center"><xsl:value-of select="course"/></td>
              <td align="center"><xsl:value-of select="year"/></td>
          </tr>
          </xsl:for-each>
          
      </table>
  </body>
  </html>
</xsl:template>

</xsl:stylesheet>