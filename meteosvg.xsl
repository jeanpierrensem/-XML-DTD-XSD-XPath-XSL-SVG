<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
version="2.0">
    
    <xsl:template match="/">
        <svg xmlns="http://www.w3.org/2000/svg">
            <line x1="100" y1="100" x2="100" y2="600" stroke="red" stroke-width="3" fill="white"></line>
            <line x1="100" y1="600" x2="1000" y2="600" stroke="red" stroke-width="3" fill="white"></line>
     
            <xsl:for-each select="meteo/mesure[@date='2006-01-01']/ville">
                <!-- dessin du text-->
               <xsl:variable name="pos" select="position()*120"/>
                <text stroke="red" stroke-width="1" font-size="20" fill="white" x="{$pos}" y="620">
                   <xsl:value-of select="@nom"/>
               </text>
            
            <!-- dessin du rectangle -->
                <xsl:variable name="temp" select="@temperature *10"/>
                <rect x="{$pos}"  y="{600 - $temp}" width="20" height="{$temp}" stroke="blue" stroke-width="1" fill="lightgreen">
                    
                    <!-- Annimation des rectangle de l'histogramme -->
                    <animate attributeName="height"
                        dur="2s"
                        values="0;{$temp};0"
                        repeatCount="indefinite"
                        ></animate>
                    
                    <animate attributeName="y"
                        dur="2s"
                        values="600;{600 - $temp};600"
                        repeatCount="indefinite"
                        ></animate>
                    
                </rect>
                
                <!--Affichage de la temperature-->
                <text x="{$pos}" y="{600 - $temp - 5}" stroke="blue" stroke-width="1" fill="black">
                    <xsl:value-of select="@temperature"/>
                </text>
                
               
                
            </xsl:for-each>
            
          
            
            
            
        </svg>
        
    </xsl:template>
  
    
    
</xsl:stylesheet>