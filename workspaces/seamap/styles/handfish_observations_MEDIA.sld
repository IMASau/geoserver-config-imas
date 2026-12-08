<?xml version="1.0" encoding="UTF-8"?>
<StyledLayerDescriptor version="1.0.0" xmlns="http://www.opengis.net/sld" xmlns:ogc="http://www.opengis.net/ogc">
  <NamedLayer>
    <Name>Handfish media points - difficulty glow</Name>
    <UserStyle>
      <FeatureTypeStyle>

        <!-- Novice difficulty -->
        <Rule>
          <Title>Difficulty Level</Title>
        </Rule>

        <!-- Novice difficulty -->
        <Rule>
          <Title>  Novice</Title>
          <ogc:Filter>
            <ogc:PropertyIsEqualTo>
              <ogc:PropertyName>difficulty_level</ogc:PropertyName>
              <ogc:Literal>novice</ogc:Literal>
            </ogc:PropertyIsEqualTo>     
          </ogc:Filter>
          <PointSymbolizer>
            <Graphic><Mark><WellKnownName>circle</WellKnownName>
              <Fill><CssParameter name="fill">#00846B</CssParameter><CssParameter name="fill-opacity">0.20</CssParameter></Fill>
            </Mark><Size>18</Size></Graphic>
          </PointSymbolizer>
          <PointSymbolizer>
            <Graphic><Mark><WellKnownName>circle</WellKnownName>
              <Fill><CssParameter name="fill">#00846B</CssParameter><CssParameter name="fill-opacity">0.50</CssParameter></Fill>
            </Mark><Size>15</Size></Graphic>
          </PointSymbolizer>
          <PointSymbolizer>
            <Graphic><Mark><WellKnownName>circle</WellKnownName>
              <Fill><CssParameter name="fill">#00846B</CssParameter><CssParameter name="fill-opacity">1.0</CssParameter></Fill>
            </Mark><Size>12</Size></Graphic>
          </PointSymbolizer>
          <PointSymbolizer>
            <Graphic><Mark><WellKnownName>circle</WellKnownName>
              <Fill><CssParameter name="fill">#54D6A1</CssParameter><CssParameter name="fill-opacity">0.85</CssParameter></Fill>
            </Mark><Size>9</Size></Graphic>
          </PointSymbolizer>
          <PointSymbolizer>
            <Graphic><Mark><WellKnownName>circle</WellKnownName>
              <Fill><CssParameter name="fill">#CCF8D8</CssParameter><CssParameter name="fill-opacity">0.95</CssParameter></Fill>
            </Mark><Size>4</Size></Graphic>
          </PointSymbolizer>
        </Rule>

        <!-- Moderate difficulty -->
        <Rule>
          <Title>  Moderate</Title>
          <ogc:Filter>
            <ogc:PropertyIsEqualTo>
              <ogc:PropertyName>difficulty_level</ogc:PropertyName>
              <ogc:Literal>moderate</ogc:Literal>
            </ogc:PropertyIsEqualTo>      
          </ogc:Filter>
          <PointSymbolizer>
            <Graphic><Mark><WellKnownName>circle</WellKnownName>
              <Fill><CssParameter name="fill">#C18400</CssParameter><CssParameter name="fill-opacity">0.20</CssParameter></Fill>
            </Mark><Size>18</Size></Graphic>
          </PointSymbolizer>
          <PointSymbolizer>
            <Graphic><Mark><WellKnownName>circle</WellKnownName>
              <Fill><CssParameter name="fill">#C18400</CssParameter><CssParameter name="fill-opacity">0.50</CssParameter></Fill>
            </Mark><Size>15</Size></Graphic>
          </PointSymbolizer>
          <PointSymbolizer>
            <Graphic><Mark><WellKnownName>circle</WellKnownName>
              <Fill><CssParameter name="fill">#C18400</CssParameter><CssParameter name="fill-opacity">1.0</CssParameter></Fill>
            </Mark><Size>12</Size></Graphic>
          </PointSymbolizer>
          <PointSymbolizer>
            <Graphic><Mark><WellKnownName>circle</WellKnownName>
              <Fill><CssParameter name="fill">#F4C64E</CssParameter><CssParameter name="fill-opacity">0.85</CssParameter></Fill>
            </Mark><Size>9</Size></Graphic>
          </PointSymbolizer>
          <PointSymbolizer>
            <Graphic><Mark><WellKnownName>circle</WellKnownName>
              <Fill><CssParameter name="fill">#FFF2A3</CssParameter><CssParameter name="fill-opacity">0.95</CssParameter></Fill>
            </Mark><Size>4</Size></Graphic>
          </PointSymbolizer>
        </Rule>

        <!-- Expert difficulty -->
        <Rule>
          <Title>  Expert</Title>
          <ogc:Filter>
            <ogc:PropertyIsEqualTo>
              <ogc:PropertyName>difficulty_level</ogc:PropertyName>
              <ogc:Literal>expert</ogc:Literal>
            </ogc:PropertyIsEqualTo>
          </ogc:Filter>
          <PointSymbolizer>
            <Graphic><Mark><WellKnownName>circle</WellKnownName>
              <Fill><CssParameter name="fill">#D53B20</CssParameter><CssParameter name="fill-opacity">0.20</CssParameter></Fill>
            </Mark><Size>18</Size></Graphic>
          </PointSymbolizer>
          <PointSymbolizer>
            <Graphic><Mark><WellKnownName>circle</WellKnownName>
              <Fill><CssParameter name="fill">#D53B20</CssParameter><CssParameter name="fill-opacity">0.50</CssParameter></Fill>
            </Mark><Size>15</Size></Graphic>
          </PointSymbolizer>
          <PointSymbolizer>
            <Graphic><Mark><WellKnownName>circle</WellKnownName>
              <Fill><CssParameter name="fill">#D53B20</CssParameter><CssParameter name="fill-opacity">1.0</CssParameter></Fill>
            </Mark><Size>12</Size></Graphic>
          </PointSymbolizer>
          <PointSymbolizer>
            <Graphic><Mark><WellKnownName>circle</WellKnownName>
              <Fill><CssParameter name="fill">#FF8760</CssParameter><CssParameter name="fill-opacity">0.85</CssParameter></Fill>
            </Mark><Size>9</Size></Graphic>
          </PointSymbolizer>
          <PointSymbolizer>
            <Graphic><Mark><WellKnownName>circle</WellKnownName>
              <Fill><CssParameter name="fill">#FFD0A6</CssParameter><CssParameter name="fill-opacity">0.95</CssParameter></Fill>
            </Mark><Size>4</Size></Graphic>
          </PointSymbolizer>
        </Rule>
        
        <Rule>
          <Title>No imagery</Title>
          <ogc:Filter>
            <ogc:PropertyIsNull>
              <ogc:PropertyName>difficulty_level</ogc:PropertyName>
            </ogc:PropertyIsNull>      
          </ogc:Filter>
          <PointSymbolizer>
            <Graphic>
                <Mark>
                    <WellKnownName>circle</WellKnownName>
                    <Fill>
                        <CssParameter name="fill">#666666</CssParameter>
                        <CssParameter name="fill-opacity">0.6</CssParameter>
                    </Fill>
                    <Stroke>
                        <CssParameter name="stroke">#666666</CssParameter>
                        <CssParameter name="stroke-width">0.5</CssParameter>                        
                    </Stroke>                    
                </Mark>
                <Size>5</Size>
             </Graphic>
          </PointSymbolizer>
        </Rule>

      </FeatureTypeStyle>
    </UserStyle>
  </NamedLayer>
</StyledLayerDescriptor>