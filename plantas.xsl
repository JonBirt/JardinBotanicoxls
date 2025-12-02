<?xml version="1.0" encoding='utf-8'?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  
  <xsl:output method="html" doctype-system="legacy-compat" encoding="utf-8"/>
  
  <xsl:template match="/jardinBotanico">
    <html lang="es">
        
        <head>
          <link href="../css/estilo.css" rel="stylesheet" type="text/css" />
          <meta charset="utf-8"/>
          <meta name="description" content="Página principal" />
          <title>Plantas</title>
        </head>
        
        <body>
          <header>
            <img src= "../img/logotipo" alt= "Reservas" />
            <a href="Zonas.xml">Zonas</a>
            <a href="plantas.xml">Plantas</a>
            <a href="actividades.xml">Actividades</a>
          </header>
        
        <main id="jardinbotanico">
          <h1>PLANTAS</h1>
          
          <!-- Aquí empieza el for-each -->
          <xsl:for-each select="plantas/planta">
            <article class="articulo">
              
              <!-- Imagen de la planta -->
              <img class="imagen" src="../img/{@foto}" alt="{nombreComun}" />


              
              <!-- Icono de sol  a la izquierda si la luminosidad es Alta -->
              <xsl:choose>
                <xsl:when test="luminosidad='Alta'">
                  <img src="../img/alta.png" class="alta-icono"/>
                </xsl:when>
              </xsl:choose>
              
              <!-- Nombre de la planta con enlace a Wikipedia -->
              <h2>
                <a>
                  <xsl:attribute name="href">
                    <xsl:value-of select="concat('https://es.wikipedia.org/wiki/', nombreComun)"/>
                  </xsl:attribute>
                  <xsl:value-of select="nombreComun"/> 
                </a>
              </h2>
              
              <!-- Luminosidad -->
              <h3>
                <xsl:value-of select="luminosidad"/>
              </h3>
              
            </article>
          </xsl:for-each>
        </main>
              
              <footer>
                <address>&#169; Desarrollado por info@birt.eus</address>
              </footer>
        </body>
    </html>
  </xsl:template>
</xsl:stylesheet>