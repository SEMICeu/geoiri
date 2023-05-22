<?php

// Load the required libraries.

  require('./lib/composer/vendor/autoload.php');

// Specify the relative path/URL of the GeoIRI library.

  $includepaths = array(
    "./lib/GeoIRI/"
  );

  set_include_path(get_include_path() . PATH_SEPARATOR . join(PATH_SEPARATOR, $includepaths));

  require_once("GeoIRI.php");
  $geoiri = new GeoIRI();

  $title = $geoiri->getToolName();
  $subtitle = 'HTTP URIs for geometries';
//  $logo = "https://joinup.ec.europa.eu/sites/default/files/ckeditor_files/images/DCAT-AP-GEO.png";
//  $logo = "https://joinup.ec.europa.eu/sites/default/files/inline-images/DCAT-AP-GEO%281%29.png";
  $logo = "http://geodcat-ap.semic.eu/common/isa-dcat-ap-geo-logo.png";
  $logotitle = "GeoDCAT-AP";
  $logourl = "https://joinup.ec.europa.eu/node/139283/";
  $defaultGeometry = "MULTIPOLYGON(((40 40, 20 45, 45 30, 40 40)),((20 35, 45 20, 30 5, 10 10, 10 30, 20 35),(30 20, 20 25, 20 15, 30 20)))";
  $defaultCRS = "4326";
//  $footer = '<p>' . $geoiri->getToolName() . ' @ GitHub: <a href="https://github.com/andrea-perego/geoiri">https://github.com/andrea-perego/geoiri</a></p>';
//  $footer = '<p>' . $geoiri->getToolName() . ' @ Stash: <a href="https://webgate.ec.europa.eu/CITnet/stash/projects/ODCKAN/repos/geoiri">https://webgate.ec.europa.eu/CITnet/stash/projects/ODCKAN/repos/geoiri</a></p>';
  $footer = '<p>This work is jointly supported by the <a href="https://joinup.ec.europa.eu/community/are3na/" target="_blank">ARe3NA</a> and <a href="https://joinup.ec.europa.eu/community/semic/" target="_blank">SEMIC</a> Actions of the <a href="http://ec.europa.eu/isa/" target="_blank">EU ISA Programme</a>.</p>';
  $footer .= '<p>';
  $footer .= ' <a href="https://joinup.ec.europa.eu/community/are3na/" target="_blank"><img alt="ARe3NA" src="http://geodcat-ap.semic.eu/common/isa-are3na-logo.jpg" height="70"></a> ';
  $footer .= ' <a href="https://joinup.ec.europa.eu/community/semic/" target="_blank"><img alt="SEMIC" src="http://geodcat-ap.semic.eu/common/isa-semic-logo.png" height="70"></a> ';
  $footer .= ' <a href="http://ec.europa.eu/isa/" target="_blank"><img alt="ISA" src="http://geodcat-ap.semic.eu/common/isa-logo.png" height="70"></a> ';
  $footer .= '</p>';
  $poweredBy = '<p>Powered by <a href="https://github.com/andrea-perego/geoiri/wiki">' . $geoiri->getToolName() . '</a></p>' . "\n";

?>
<!DOCTYPE html>
<html lang="en">
  <head>
    <title><?php echo $title; ?> - <?php echo $subtitle; ?></title>
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <link rel="stylesheet" type="text/css" href="http://geodcat-ap.semic.eu/common/normalize.css"/>
    <link rel="stylesheet" type="text/css" href="http://fonts.googleapis.com/css?family=Source+Sans+Pro:400,400italic,600,600italic,300"/>
    <link rel="stylesheet" type="text/css" href="http://geodcat-ap.semic.eu/common/screen.css"/>
    <link rel="stylesheet" type="text/css" href="./css/style.css"/>
    <script type="text/javascript" src="./js/script.js"></script>
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
  </head>
  <body>
    <header>
      <div class="logo"><a href="<?php echo $logourl; ?>" target="_blank"><img src="<?php echo $logo; ?>" title="<?php echo $logotitle; ?>" width="90" height="90"/></a></div>
      <h1><?php echo $title; ?></h1>
      <p class="subtitle"><?php echo $subtitle; ?></p>
    </header>
    <nav>
    </nav>
    <section id="input-box">
      <form id="geoiri" action="." method="get" onsubmit="getGeoIRI();return false;">
        <h1>
          <label for="geometry-wkt">Geometry (WKT)</label>
          <span style="float:right">
            <a class="info" href="http://www.epsg-registry.org/" target="_new" title="Click here for the list of EPSG coordinate reference systems.">i</a>
            <label for="srid">EPSG : </label>
            <input type="text" title="Coordinate Reference System" id="srid" value="<?php echo $defaultCRS; ?>" maxlength="6" size="6"/>
            <input type="submit" id="getgeoiri" value="Get GeoIRI"/>
          </span>
        </h1>
        <textarea id="geometry-wkt" title="Type or copy &amp; paste a WKT-encoded geometry"><?php echo $defaultGeometry; ?></textarea>
      </form>
      <p><strong>NB</strong>: The axis order in the WKT-encoded geometry must be longitude / latitude, irrespective of the selected coordinate reference system.</p>
      <?php echo $poweredBy; ?>
    </section>
    <aside>
    </aside>
    <footer><?php echo $footer; ?></footer>
  </body>
</html>
