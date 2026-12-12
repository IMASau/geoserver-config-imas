<#ftl output_format="HTML" auto_esc=true>

<#-- Region colours - match SLD -->
<#assign colours = {
  "NWC":    "#27B3A2",
  "NECT":   "#E5AD36",
  "EC":     "#E77B50",
  "CEC":    "#4C98D5",
  "GOB":    "#A6B83F",
  "TAS":    "#AB6DC3",
  "SECDEC": "#E98191",
  "FHNB":   "#55B879",
  "WC":     "#3989B3"
}>

<#list features as feature>
  <#if (feature_index < 1)>

    <#assign regionCode = feature.RegionCE_Code.value>
    <#assign regionColour = colours[regionCode]>

    <div class="feature" style="padding:5px; text-align:center;">

      <h5 style="margin-bottom:10px;">
        Recreational Fishing
      </h5>

      <div style="font-size:11px; margin-bottom:4px;">
        CE reporting area
      </div>

      <div style="display:inline-block; background:${regionColour}80; border:1px solid ${regionColour}; border-radius:4px; padding:3px 12px; font-size:14px; font-weight:bold; color:#232323;">
        ${regionCode}
      </div>

      <div style="margin-top:6px; font-size:11.5px; font-style:italic; max-width:240px;">
        ${feature.RegionCE.value}
      </div>

    </div>

  </#if>
</#list>