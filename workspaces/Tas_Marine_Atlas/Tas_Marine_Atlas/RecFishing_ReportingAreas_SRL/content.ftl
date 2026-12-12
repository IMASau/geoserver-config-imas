<#ftl output_format="HTML" auto_esc=true>

<#-- Region colours - match SLD -->
<#assign colours = {
  "East Coast":  "#00cc00",
  "North Coast":  "#E88354",
  "West Coast": "#9D51EB"
}>

<#list features as feature>
  <#if (feature_index < 1)>

    <#assign region = feature.Region.value>
    <#assign regionColour = colours[region]>

    <div class="feature" style="padding:5px; text-align:center;">

      <h5 style="margin-bottom:10px;">
        Recreational Fishing: Rock Lobster
      </h5>

      <div style="font-size:11px; margin-bottom:4px;">
        Reporting area
      </div>

      <div style="display:inline-block; background:${regionColour}80; border:1px solid ${regionColour}; border-radius:4px; padding:3px 12px; font-size:14px; font-weight:bold; color:#232323;">
        # ${feature.Area.value}
      </div>

      <div style="margin:6px auto 0 auto; font-size:11.5px; font-style:italic; max-width:240px;">
        ${feature.Region.value}
      </div>

    </div>

  </#if>
</#list>