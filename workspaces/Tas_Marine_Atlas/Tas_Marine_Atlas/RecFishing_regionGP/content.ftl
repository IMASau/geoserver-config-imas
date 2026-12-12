<#ftl output_format="HTML" auto_esc=true>

<#list features as feature>
  <#if (feature_index < 1)>

    <#-- Check whether values exist -->
    <#assign catchRecorded = feature["Value"].value?? && feature["Value"].value?has_content>
    <#assign seRecorded = feature["SE"].value?? && feature["SE"].value?has_content>
    <#assign rseRecorded = feature["RSE"].value?? && feature["RSE"].value?has_content>
    <#assign householdsRecorded = feature["No_HHs"].value?? && feature["No_HHs"].value?has_content>

    <#-- Convert available values to numbers -->
    <#if catchRecorded>
      <#assign catch = feature["Value"].value?number>
    </#if>
    <#if seRecorded>
      <#assign se = feature["SE"].value?number>
    </#if>
    <#if rseRecorded>
      <#assign rse = feature["RSE"].value?number>
    </#if>
    <#if householdsRecorded>
      <#assign households = feature["No_HHs"].value?number>
    </#if>

    <#-- Reliability warnings -->
    <#assign highUncertainty = catchRecorded && rseRecorded && (rse >= 40)>
    <#assign limitedReporting = catchRecorded && householdsRecorded && (households < 30)>

    <#-- Catch colours - match SLD -->
    <#if catchRecorded>

      <#if (catch <= 1000)>
        <#assign catchColour = "#edf8e9">
        <#assign catchTextColour = "#232323">
      <#elseif (catch <= 2500)>
        <#assign catchColour = "#bce5b5">
        <#assign catchTextColour = "#232323">
      <#elseif (catch <= 12500)>
        <#assign catchColour = "#83cb83">
        <#assign catchTextColour = "#232323">
      <#elseif (catch <= 35000)>
        <#assign catchColour = "#48a95d">
        <#assign catchTextColour = "#232323">
      <#elseif (catch <= 300000)>
        <#assign catchColour = "#1e803c">
        <#assign catchTextColour = "#ffffff">
      <#else>
        <#assign catchColour = "#004c20">
        <#assign catchTextColour = "#ffffff">
      </#if>

    <#else>
      <#assign catchColour = "#e6e6e6">
      <#assign catchTextColour = "#555555">
    </#if>

    <div class="feature" style="padding:5px; text-align:center; min-width:220px;">

      <#-- Species group and season -->
      <h5 style="margin-bottom:4px; font-size:12px;">
        ${(feature.SpeciesGroup.value)!""} &middot; ${(feature.Season.value)!""}
      </h5>

      <#-- Species common name -->
      <h6 style="margin-bottom:4px; font-weight:500; font-size:12px; letter-spacing:1.35px; text-transform:none;">
        ${(feature.Species_common_name.value)!""}
      </h6>

      <#-- Region -->
      <h6 style="margin-bottom:9px; font-style:italic; font-weight:normal; letter-spacing:normal; text-transform:none;">
        ${(feature.Region.value)!""}
      </h6>

      <#-- Catch heading -->
      <div style="margin-bottom:3px; font-size:11px;">
        Estimated catch
      </div>

      <#-- Catch estimate -->
      <div style="background:${catchColour}; color:${catchTextColour}; padding:5px 10px; margin-bottom:7px; border-radius:6px;">

        <#if catchRecorded>

          <div style="font-size:15px; line-height:1.4;">
            <b>${catch?string("#,##0")}</b>
            <#if seRecorded>
              <span style="font-size:13px;">&plusmn; ${se?string("#,##0")}</span>
            </#if>
          </div>

          <div style="font-size:10px; margin-top:2px;">
            Individuals<#if seRecorded> (&plusmn; standard error)</#if>
          </div>

        <#else>
          <span style="font-size:12px; font-style:italic;">No data available</span>
        </#if>

      </div>

      <#-- Reliability statistics -->
      <table style="border-collapse:collapse; width:100%; border:none; background:transparent; font-size:11px; line-height:1.3; margin-top:2px;">
        <#-- Relative standard error -->
        <tr style="background:transparent;">
          <td style="padding:2px 4px; text-align:left; border:none; background:transparent;" title="Standard error expressed as a percentage of the estimate.">
            Relative standard error
          </td>

          <td style="padding:2px 0; text-align:right; border:none; background:transparent; white-space:nowrap;">

            <#if rseRecorded>
              <#if highUncertainty>
                <span style="background:#fff3dc; color:#99600e; padding:2px 4px; border-radius:3px;" title="Estimates with a relative standard error of 40% or greater are considered imprecise;">
                  &#9888; <b>${rse?string("0.#")}%</b>
                </span>
              <#else>
                <b style="padding-right:4px;">${rse?string("0.#")}%</b>
              </#if>
            <#else>
              &mdash;
            </#if>

          </td>
        </tr>

        <#-- Reporting households -->
        <tr style="background:transparent;">
          <td style="padding:2px 4px; text-align:left; border:none; background:transparent;">
            Reporting households
          </td>

          <td style="padding:2px 0; text-align:right; border:none; background:transparent; white-space:nowrap;">

            <#if householdsRecorded>
              <#if limitedReporting>
                <span style="background:#fff3dc; color:#99600e; padding:2px 4px; border-radius:3px;" title="Estimates based on fewer than 30 reporting households may not be representative;">
                  &#9888; <b>${households?string("#,##0")}</b>
                </span>
              <#else>
                <b style="padding-right:4px;">${households?string("#,##0")}</b>
              </#if>
            <#else>
              &mdash;
            </#if>

          </td>
        </tr>

      </table>

      <#-- Reliability warning -->
      <#if highUncertainty || limitedReporting>

        <div style="border-top:1px solid #dddddd; margin-top:6px; padding-top:5px; color:#99600e; font-size:11px; line-height:1.35;">

          <b>
            <#if highUncertainty>High uncertainty</#if>
            <#if highUncertainty && limitedReporting> &middot; </#if>
            <#if limitedReporting>Limited reporting</#if>
          </b>

          <div style="color:rgba(0,0,0,0.50); font-size:10px;">Interpret this estimate with caution.</div>

        </div>

      </#if>

    </div>

  </#if>
</#list>