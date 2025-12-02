<?xml version="1.0" encoding='utf-8'?>
<xsl:stylesheet version="1.0" 
xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  
  <xsl:output method="html" doctype-system="legacy-compat" encoding="utf-8"/>
  
  <xsl:template match="/jardinBotanico">
    <html lang="es">
      
      <head>
        <link href="../css/estilo.css" rel="stylesheet" type="text/css" />
        <meta charset="utf-8"/>
        <meta name="description" content="Página principal" />
        <title>zonas</title>
      </head>
      
      <body>
        <!-- Menu superior con enlaces -->
        <header>
          <img src= "../img/logotipo.png" alt= "Reservas" />
          <a href="Zonas.xml">Zonas</a>
          <a href="plantas.xml">Plantas</a>
          <a href="actividades.xml">Actividades</a>
        </header>
        
        <main>
          <h1>ZONAS</h1>
          <table>
            <tr>
              <th>ZONA</th>
              <th>Ubicacion</th>
              <th>Horario</th>
              <!-- Sólo aparecerán los que abren a partir de las 10:00 -->
            </tr>
            <xsl:for-each select="zonas/zona[number(substring-before(horarioapertura, ':')) &gt;= 10]">
           <tr>
              <td><xsl:value-of select="nombre"/></td>
                <!-- Si contiene Exterior saldrá en azul -->
              <td>
                  <xsl:choose>
                    <xsl:when test="contains(ubicacion, 'Exterior')">
                      <span class="azul">
                        <xsl:value-of select="ubicacion"/>
                      </span>
                    </xsl:when>
                    <xsl:otherwise>
                      <xsl:value-of select="ubicacion"/>
                    </xsl:otherwise>
                  </xsl:choose>
              </td>
              <td><xsl:value-of select="horarioapertura" /> -  <xsl:value-of select="horariocierre"/></td>
            </tr>
            </xsl:for-each>
          
      </table>			
    </main>
    <footer>
      <address>&#169; Desarrollado por info@birt.eus</address>
    </footer>
      </body>
</html>
</xsl:template> 
</xsl:stylesheet>
    