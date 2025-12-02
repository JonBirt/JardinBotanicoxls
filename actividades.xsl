<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  
  <xsl:output method="html" doctype-system="legacy-compat" encoding="utf-8"/>
  
  <!-- Variable del mes -->
  <xsl:variable name="mes" select="'11'"/>
  
  <!-- PLANTILLA PRINCIPAL -->
  <xsl:template match="/jardinBotanico">
    <html lang="es">
      <head>
        <meta charset="utf-8"/>
        <link href="../css/estilo.css" rel="stylesheet" type="text/css"/>
        <title>Actividades</title>
      </head>
      
      <body>
        <header>
          <img src="../img/logotipo.png" alt="Reservas" />
          <a href="Zonas.xml">Zonas</a>
          <a href="plantas.xml">Plantas</a>
          <a href="actividades.xml">Actividades</a>
        </header>
        
        <main>
          <h1>ACTIVIDADES DEL MES <xsl:value-of select="$mes"/></h1>
          
          <!-- Selección y ordenación de actividades -->
          <xsl:apply-templates 
            select="actividades/actividad[substring(fechaHora,6,2) = $mes]">
            <xsl:sort select="fechaHora" data-type="text" order="ascending"/>
          </xsl:apply-templates>
          
        </main>
        <!-- Pie de página -->
        <footer>
          <address>&#169; Desarrollado por info@birt.eus</address>
        </footer>
      </body>
    </html>
  </xsl:template>
  
  <!-- PLANTILLA ACTIVIDAD -->
  <xsl:template match="actividad">
    <article class="actividades">
      
      <h4>
        <xsl:value-of select="titulo"/>
        <xsl:text> - </xsl:text>
        <xsl:value-of select="count(responsables/responsable)"/>
        <xsl:text> responsables</xsl:text>
      </h4>
      
      <h2>
        Fecha: 
        <!-- Fecha de la actividad -->
        <xsl:value-of select="substring-before(fechaHora,'T')"/>
      </h2>
      
      <h2>
        Hora: 
        <!-- Hora de la actividad -->
        <xsl:value-of select="substring(substring-after(fechaHora,'T'),1,5)"/>
      </h2>
      
      <h2>
        Lugar: 
        <!-- Lugar de la actividad -->
        <xsl:value-of select="@sala"/>
      </h2>
      
      <ul>
        <xsl:apply-templates select="responsables/responsable"/>
      </ul>
      
    </article>
  </xsl:template>
  
  <!-- PLANTILLA RESPONSABLE -->
  <xsl:template match="responsable">
    <li>
      <xsl:value-of select="nomresponsable"/>
      <xsl:text> - </xsl:text>
      <xsl:value-of select="email"/>
    </li>
  </xsl:template>
  
</xsl:stylesheet>
