<?xml version="1.0" encoding="utf-8" ?>
<!--

  # Copyright (c) 2015-2016, Andrea Perego <http://about.me/andrea.perego>
  # Licence: http://opensource.org/licenses/MIT
  
-->
<xsl:transform
    xmlns:rec     = "http://www.w3.org/2001/02pd/rec54#"
    xmlns:xsl     = "http://www.w3.org/1999/XSL/Transform"
    xmlns:rdf     = "http://www.w3.org/1999/02/22-rdf-syntax-ns#"
    xmlns:rdfs    = "http://www.w3.org/2000/01/rdf-schema#"
    xmlns:owl     = "http://www.w3.org/2002/07/owl#"
    xmlns:dcterms = "http://purl.org/dc/terms/"
    xmlns:foaf    = "http://xmlns.com/foaf/0.1/"
    xmlns:schema  = "http://schema.org/"
    xmlns:cc      = "http://creativecommons.org/ns#"
    xmlns:dcat    = "http://www.w3.org/ns/dcat#"
    xmlns:wdrs    = "http://www.w3.org/2007/05/powder-s#"
    xmlns:sioc    = "http://rdfs.org/sioc/ns#"
    xmlns:vs      = "http://www.w3.org/2003/06/sw-vocab-status/ns#"
    xmlns:vann    = "http://purl.org/vocab/vann/"
    xmlns:voaf    = "http://purl.org/vocommons/voaf#"
    xmlns:locn    = "http://www.w3.org/ns/locn#"
    version="1.0">

  <xsl:output method="html"
              doctype-system="about:legacy-compact"
              media-type="text/html"
              omit-xml-declaration="yes"
              encoding="UTF-8"
              indent="yes" 
              exclude-result-prefixes="rec xsl rdf rdfs owl dcterms foaf schema cc dcat wdrs sioc vs vann locn"/>

<!-- Parameter for the code of the language used. -->              
              
  <xsl:param name="l">
    <xsl:text>en</xsl:text>
  </xsl:param>

<!-- Parameters passed to the XSLT by GeoIRI. -->  
  
  <xsl:param name="wkt"/>
  <xsl:param name="srs"/>
  <xsl:param name="srsdescr"/>
  <xsl:param name="geojsonas4326"/>
  <xsl:param name="geojsonassmp"/>

<!-- Main template -->  
  
  <xsl:template match="/">
  
    <xsl:param name="title" select="rdf:RDF/rdf:Description[foaf:primaryTopicOf]/rdfs:label"/>
    <xsl:param name="alternate">
      <xsl:for-each select="rdf:RDF/rdf:Description[dcterms:format]">
        <link rel="alternate" title="{rdfs:label}" href="{@rdf:about}" type="{dcterms:format/rdf:value}" />
      </xsl:for-each>
    </xsl:param>
    <xsl:param name="formatList">
      <xsl:for-each select="rdf:RDF/rdf:Description[dcterms:format]">
        <xsl:if test="dcterms:format/rdf:value != 'text/html'">
          <a href="{@rdf:about}" title="{rdfs:comment}"><xsl:value-of select="rdfs:label"/></a><xsl:text> </xsl:text>
        </xsl:if>
      </xsl:for-each>
    </xsl:param>
    <xsl:param name="googleMapsLink">
      <xsl:if test="rdf:RDF/rdf:Description[dcterms:format/rdf:value = 'application/vnd.google-earth.kml+xml']">
        <div><a href="http://maps.google.com/?q={rdf:RDF/rdf:Description/@rdf:about}">View on Google Maps</a></div>
      </xsl:if>  
    </xsl:param>

<html xml:lang="{$l}" lang="{$l}">
  <head>
    <title><xsl:value-of select="$title"/></title>
    <xsl:copy-of select="$alternate"/>
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>            
<link rel="stylesheet" type="text/css" href="/common/normalize.css"/>
<link rel="stylesheet" type="text/css" href="http://fonts.googleapis.com/css?family=Source+Sans+Pro:400,400italic,600,600italic,300"/>
<link rel="stylesheet" type="text/css" href="/common/screen.css"/>
    <link rel="stylesheet" href="http://cdn.leafletjs.com/leaflet-0.7.3/leaflet.css" />    
    <link rel="stylesheet" href="../../../css/style.css" type="text/css" />
    <link rel="stylesheet" href="../../../css/map.css" type="text/css" />
    <script src="http://cdn.leafletjs.com/leaflet-0.7.3/leaflet.js"></script>
    <script type="text/javascript" src="../../../js/script.js"></script>
  </head>
  <body>
    <header>
      <div class="logo"><a href="https://joinup.ec.europa.eu/node/139283/" target="_blank"><img src="https://joinup.ec.europa.eu/sites/default/files/inline-images/DCAT-AP-GEO%281%29.png" title="GeoDCAT-AP" width="90" height="90"/></a></div>
      <h1>GeoIRI</h1>
      <p class="subtitle">HTTP URIs for geometries</p>
    </header>
    <nav>
    </nav>
    <section id="input-box">
      <form id="geoiri" action="../../.." method="get" onsubmit="getGeoIRI();return false;">
        <h1>
          <label for="geometry-wkt">Geometry (WKT)</label>
          <span style="float:right;">
            <a class="info" href="http://www.epsg-registry.org/" target="_new" title="Click here for the list of EPSG coordinate reference systems.">i</a>
            <label for="srid">EPSG : </label>
            <input type="text" title="Coordinate Reference System" id="srid" value="{$srs}" maxlength="6" size="6"/>
            <input type="submit" style="margin-left:5px;" id="getgeoiri" value="Get GeoIRI"/>
          </span>
        </h1>
        <textarea id="geometry-wkt" title="Type or copy &amp; paste a WKT-encoded geometry"><xsl:value-of select="$wkt"/></textarea>
      </form>
      <p><strong>NB</strong>: The axis order in the WKT-encoded geometry must be longitude / latitude, irrespective of the selected coordinate reference system.</p>
      <p>Powered by <a href="https://github.com/andrea-perego/geoiri/wiki">GeoIRI</a></p>      
    </section>
    <section id="map-box">
      <div>
<!--      
        <p>Representations of this geometry are also available in the following encodings:</p>
-->        
        <div id="format-list">
          <xsl:copy-of select="$formatList"/>
        </div>
      </div>
      <div id="map"></div>
    </section>
    <aside>
    </aside>
    <footer><p>This work is jointly supported by the <a href="https://joinup.ec.europa.eu/community/are3na/" target="_blank">ARe3NA</a> and <a href="https://joinup.ec.europa.eu/community/semic/" target="_blank">SEMIC</a> Actions of the <a href="http://ec.europa.eu/isa/" target="_blank">EU ISA Programme</a>.</p><p> <a href="https://joinup.ec.europa.eu/community/are3na/" target="_blank"><img alt="ARe3NA" src="https://joinup.ec.europa.eu/sites/default/files/imagecache/community_logo/22/2d/97/Are3na_small.png" width="70" height="70"/></a>  <a href="https://joinup.ec.europa.eu/community/semic/" target="_blank"><img alt="SEMIC" src="https://joinup.ec.europa.eu/sites/default/files/imagecache/community_logo/cb/8f/68/SEMIC_Community_Logo.png" width="70" height="70"/></a>  <a href="http://ec.europa.eu/isa/" target="_blank"><img alt="ISA" src="http://joinup.ec.europa.eu/sites/default/files/ckeditor_files/images/isa_logo.png" width="70" height="70"/></a> </p></footer>
    <script type="text/javascript">
      function onEachFeature(feature, layer) {
        if (feature.properties &amp;&amp; feature.properties.popupContent) {
          layer.bindPopup(feature.properties.popupContent);
        }
      }    
      var featurecollection = {
        "title": "Geometry (WKT): <xsl:value-of select="$wkt"/> - EPSG: <xsl:value-of select="$srs"/> <xsl:value-of select="$srsdescr"/>",
        "type": "FeatureCollection",
        "features": [
          {"geometry": {
            "type": "GeometryCollection",
            "geometries": [
              <xsl:value-of select="$geojsonas4326"/>
            ]
          },
          "type": "Feature",
          "properties": {
            "popupContent": '<p>Geometry (WKT):</p>' + '<p><code><xsl:value-of select="$wkt"/></code></p>' + '<p>EPSG: <xsl:value-of select="$srs"/> <xsl:value-of select="$srsdescr"/></p>'
          }}
        ]
      };
      var geometry = L.geoJson(featurecollection, { onEachFeature : onEachFeature });
      var map = L.map('map').setView([0,0],1);
      L.tileLayer('http://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
        attribution: 'Map data © <a href="http://openstreetmap.org">OpenStreetMap</a> contributors, <a href="http://creativecommons.org/licenses/by-sa/2.0/">CC-BY-SA</a>',
        maxZoom: 18
      }).addTo(map);
      geometry.addTo(map);
      map.fitBounds(geometry.getBounds());
    </script>
   </body>
</html>
    
  </xsl:template>

</xsl:transform>
