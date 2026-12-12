<#ftl output_format="HTML" auto_esc=true>

<#-- Region colours - match SLD -->
<#assign colours = {
  "NC":  "#70c1b3",
  "EC":  "#f4b942",
  "SEC": "#ce6a85",
  "WC":  "#4059ad"
}>

<#list features as feature>
  <#if (feature_index < 1)>

    <#assign regionCode = feature.RegionGP_Code.value>
    <#assign regionColour = colours[regionCode]>

    <div class="feature" style="padding:5px; text-align:center;">

      <h5 style="margin-bottom:10px;">
        Recreational Fishing
      </h5>

      <div style="font-size:11px; margin-bottom:4px;">
        GP reporting area
      </div>

      <div style="display:inline-block; background:${regionColour}80; border:1px solid ${regionColour}; border-radius:4px; padding:3px 12px; font-size:14px; font-weight:bold; color:#232323;">
        ${regionCode}
      </div>

      <div style="margin-top:6px; font-size:11.5px; font-style:italic; max-width:240px;">
        ${feature.RegionGP.value}
      </div>

    </div>

  </#if>
</#list>