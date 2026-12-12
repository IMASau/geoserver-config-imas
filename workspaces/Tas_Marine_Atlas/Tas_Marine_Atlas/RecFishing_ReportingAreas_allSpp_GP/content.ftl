<#ftl output_format="HTML" auto_esc=true>

<#list features as feature>
  <#if (feature_index < 1)>

    <#-- Determine whether data is Catch or Effort -->
    <#assign metric = (feature.Metric.value)?lower_case>

    <#-- Metric-specific labels -->
    <#if metric == "catch">
      <#assign metricHeading = "Estimated catch">
      <#assign metricUnits = "Individuals">
      <#assign cautionText = "Interpret catch estimate with caution.">
    <#elseif metric == "effort">
      <#assign metricHeading = "Estimated effort">
      <#assign metricUnits = "Fisher days">
      <#assign cautionText = "Interpret effort estimate with caution.">
    </#if>

    <#-- Check whether values exist -->
    <#assign valueRecorded = ((feature["Value"].value)!"")?has_content>
    <#assign seRecorded = ((feature["SE"].value)!"")?has_content>
    <#assign rseRecorded = ((feature["RSE"].value)!"")?has_content>
    <#assign householdsRecorded = ((feature["No_HHs"].value)!"")?has_content>

    <#-- Convert available values to numbers -->
    <#if valueRecorded>
      <#assign estimate = feature["Value"].value?number>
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
    <#assign highUncertainty = valueRecorded && rseRecorded && (rse >= 40)>
    <#assign limitedReporting = valueRecorded && householdsRecorded && (households < 30)>

    <#-- Default colours for missing data or unknown metric -->
    <#assign valueColour = "#e6e6e6">
    <#assign valueTextColour = "#555555">

    <#-- Catch colours - match SLD -->
    <#if valueRecorded && metric == "catch">

      <#if (estimate <= 7000)>
        <#assign valueColour = "#edf8e9">
        <#assign valueTextColour = "#232323">
      <#elseif (estimate <= 20000)>
        <#assign valueColour = "#bce5b5">
        <#assign valueTextColour = "#232323">
      <#elseif (estimate <= 70000)>
        <#assign valueColour = "#83cb83">
        <#assign valueTextColour = "#232323">
      <#elseif (estimate <= 120000)>
        <#assign valueColour = "#48a95d">
        <#assign valueTextColour = "#232323">
      <#elseif (estimate <= 180000)>
        <#assign valueColour = "#1e803c">
        <#assign valueTextColour = "#ffffff">
      <#else>
        <#assign valueColour = "#004c20">
        <#assign valueTextColour = "#ffffff">
      </#if>

    <#-- Default colours for missing data or unknown metric -->
    <#assign valueColour = "#e6e6e6">
    <#assign valueTextColour = "#555555">

    <#-- Catch colours - match SLD -->
    <#if valueRecorded && metric == "catch">

      <#if (estimate <= 100000)>
        <#assign valueColour = "#edf8e9">
        <#assign valueTextColour = "#232323">
      <#elseif (estimate <= 250000)>
        <#assign valueColour = "#bce5b5">
        <#assign valueTextColour = "#232323">
      <#elseif (estimate <= 400000)>
        <#assign valueColour = "#83cb83">
        <#assign valueTextColour = "#232323">
      <#elseif (estimate <= 600000)>
        <#assign valueColour = "#48a95d">
        <#assign valueTextColour = "#232323">
      <#elseif (estimate <= 1000000)>
        <#assign valueColour = "#1e803c">
        <#assign valueTextColour = "#ffffff">
      <#else>
        <#assign valueColour = "#004c20">
        <#assign valueTextColour = "#ffffff">
      </#if>

    <#-- Effort colours - match SLD -->
    <#elseif valueRecorded && metric == "effort">

      <#if (estimate <= 20000)>
        <#assign valueColour = "#ffffe5">
        <#assign valueTextColour = "#232323">
      <#elseif (estimate <= 105000)>
        <#assign valueColour = "#fee3a0">
        <#assign valueTextColour = "#232323">
      <#elseif (estimate <= 120000)>
        <#assign valueColour = "#feb44e">
        <#assign valueTextColour = "#232323">
      <#elseif (estimate <= 155000)>
        <#assign valueColour = "#f47c19">
        <#assign valueTextColour = "#232323">
      <#elseif (estimate <= 200000)>
        <#assign valueColour = "#c44b09">
        <#assign valueTextColour = "#ffffff">
      <#else>
        <#assign valueColour = "#852c04">
        <#assign valueTextColour = "#ffffff">
      </#if>

    </#if>
    <div class="feature" style="padding:5px; text-align:center; min-width:220px;">

      <#-- Species group and season -->
      <h5 style="margin-bottom:2px;">
        ${feature.SpeciesGroup.value} &middot; ${feature.Season.value?replace("/", "-20")}
      </h5>

      <#-- Species common name -->
      <h6 style="margin-bottom:8px; font-weight:500; letter-spacing:1.35px; text-transform:none;">
        ${feature.Species_common_name.value}
      </h6>

      <#-- Region -->
      <h6 style="margin-bottom:9px; font-style:italic; font-weight:normal; letter-spacing:normal; text-transform:none;">
        ${feature.Region.value}
      </h6>

      <#-- Metric heading -->
      <div style="margin-bottom:3px; font-size:11px;">
        ${metricHeading}
      </div>

      <#-- Estimate -->
      <div style="background:${valueColour}; color:${valueTextColour}; padding:5px 10px; margin-bottom:6px; border-radius:6px;">

        <#if valueRecorded>

          <div style="font-size:15px; line-height:1.4;">
            <b>${estimate?string("#,##0")}</b>
            <#if seRecorded>
              <span style="font-size:13px;">&plusmn; ${se?string("#,##0")}</span>
            </#if>
          </div>

          <div style="font-size:10px; margin-top:2px;">
            ${metricUnits}<#if seRecorded> (&plusmn; standard error)</#if>
          </div>

        <#else>
          <span style="font-size:12px; font-style:italic;">No data available</span>
        </#if>

      </div>

      <#-- Reliability statistics -->
      <table style="border-collapse:collapse; width:100%; border:none; background:transparent; font-size:11px; line-height:1.3; margin-top:5px;">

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

        <div style="border-top:1px solid #dddddd; margin-top:7px; padding-top:5px; color:#99600e; font-size:11px; line-height:1.35;">

          <b>
            <#if highUncertainty>High uncertainty</#if>
            <#if highUncertainty && limitedReporting> &middot; </#if>
            <#if limitedReporting>Limited reporting</#if>
          </b>

          <div style="color:rgba(0,0,0,0.50); font-size:10px;">${cautionText}</div>

        </div>

      </#if>

    </div>

  </#if>
</#list>