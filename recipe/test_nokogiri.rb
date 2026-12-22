require "nokogiri"

abort "bundled libxml2" unless Nokogiri::VersionInfo.instance.libxml2_using_system?
abort "XML" unless Nokogiri::XML("<a><b>x</b></a>").at_xpath("//b").text == "x"
abort "HTML5" unless Nokogiri::HTML5("<p class='y'>z</p>").at_css("p.y").text == "z"

style = Nokogiri::XSLT(<<~XSL)
  <xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:template match="/"><out><xsl:value-of select="a/b"/></out></xsl:template>
  </xsl:stylesheet>
XSL
abort "XSLT" unless style.transform(Nokogiri::XML("<a><b>x</b></a>")).root.text == "x"
