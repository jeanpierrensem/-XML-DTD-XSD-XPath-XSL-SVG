<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    exclude-result-prefixes="xs"
    version="2.0">
    
    <xsl:template match="/meteo">
          
          <html>
              <head>
                  <title> Meteo</title>
              </head>
              <body>
                  <h1> Liste de Mesures</h1>
                  <xsl:for-each select="mesure[@date='2006-01-01']">
                        <ul>
                            <li> Température à la date :  <xsl:value-of select="@date"/></li>
                        </ul>
                        
                        <table border="1" width="90%">
                            <tr>
                                 <th> VILLE </th> <th>TEMPERATURE</th> 
                            </tr>
                            <tbody>
                                <xsl:for-each select="ville">
                                    <tr> 
                                        <td> <xsl:value-of select="@nom"/> </td>
                                        <td> <xsl:value-of select="@temperature"/> </td>
                                    </tr>
                                </xsl:for-each>
                                
                                <tr> 
                                    <td> <b>Température max </b></td>
                                    <td> <b><xsl:value-of select="max(ville/@temperature)"/></b> </td>
                                </tr>
                                <tr> 
                                    <td> <b>Température Min </b></td>
                                    <td> <b><xsl:value-of select="min(ville/@temperature)"/></b> </td>
                                </tr>
                                <tr> 
                                    <td> <b>Température moyenne </b></td>
                                    <td> <b><xsl:value-of select="avg(ville/@temperature)"/></b> </td>
                                </tr>
                                <tr>
                                    <td> nombre de ville </td>
                                    <td> <xsl:value-of select="count(ville)"/></td>
                                </tr>
                               
                         
                            </tbody>
                        </table>
                        
                    </xsl:for-each>
              </body>
          </html>
        
    </xsl:template>
    
</xsl:stylesheet>