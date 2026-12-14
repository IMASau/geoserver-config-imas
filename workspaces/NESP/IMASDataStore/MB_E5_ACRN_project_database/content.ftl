<#assign maxProjects = 20>
<#assign projectRows = []>
<#assign featureCount = 0>


<#-- Habitat colours match the third ring of the map symbology -->
<#assign habitatMap = {
  "coral":          "#ff4dff",
  "estuary":        "#00a6d6",
  "kelp":           "#6f4a24",
  "mangrove":       "#00802b",
  "saltmarsh":      "#cc3300",
  "seagrass":       "#00cc44",
  "shellfish reef": "#8a2be2",
  "wetlands":       "#1a4dff"
}>


<#list features as feature>

  <#assign featureCount = featureCount + 1>

  <#if feature_index < maxProjects>

    <#assign projectRows = projectRows + [{
      "Project_ID": feature.Project_ID.value,
      "Project_URL": feature.Project_URL.value,
      "Habitat_Type": feature.Habitat_Type.value,
      "Species": feature.Species.value,
      "Restoration_Method": feature.Restoration_Method.value,
      "Location": feature.Location.value,
      "Country": feature.Country.value,
      "Project_Work_Start": feature.Project_Work_Start.value
    }]>

  </#if>

</#list>


<style>

  /* Scrollable table viewport and outer border */
  .project-scroll {
    max-height: 400px;
    max-width: 100%;
    width: fit-content;
    box-sizing: border-box;
    overflow: auto;
    border: 1px solid #4b4c4e;

    scrollbar-width: thin;
    scrollbar-color: #c5c9cd transparent;
  }


  /* Lightweight scrollbar for Chrome / Edge / Safari */
  .project-scroll::-webkit-scrollbar {
    width: 9px;
    height: 9px;
  }

  .project-scroll::-webkit-scrollbar-track {
    background: transparent;
  }

  .project-scroll::-webkit-scrollbar-thumb {
    background: #c5c9cd;
    border: 2px solid transparent;
    background-clip: content-box;
    border-radius: 8px;
  }

  .project-scroll::-webkit-scrollbar-thumb:hover {
    background: #aeb4b9;
  }


  /* Table structure */
  .project-table {
    width: auto;
    table-layout: auto;
    border-collapse: separate;
    border-spacing: 0;
    border: none;
    font-size: 12px;
  }


  /* Sticky column headings */
  .project-table th {
    position: sticky;
    top: 0;
    z-index: 2;

    padding: 6px 7px;
    font-size: 10.5px;
    font-weight: 600;
    text-transform: none;
    vertical-align: middle;
    text-align: left;
    line-height: 1.1;
    white-space: nowrap;
    letter-spacing: .1em;

    background: #e9ebed;

    border: none !important;
    border-right: 1px solid #d4d7da !important;
    border-bottom: 1px solid #c8ccd1 !important;
  }


  /* Body cells */
  .project-table td {
    padding: 5px 7px;
    vertical-align: middle;
    white-space: nowrap;

    border: none !important;
    border-right: 1px solid #d4d7da !important;
    border-bottom: 1px solid #e1e3e5 !important;
  }


  /* No internal vertical line after the final column */
  .project-table th:last-child,
  .project-table td:last-child {
    border-right: none !important;
  }


  /* No internal horizontal line after the final row */
  .project-table tr:last-child td {
    border-bottom: none !important;
  }


  /* Alternating row colours */
  .project-row-even td {
    background: #ffffff !important;
  }

  .project-row-odd td {
    background: #f4f5f6 !important;
  }

</style>


<#if projectRows?size gt 0>

  <div class="featureblock2" style="padding:5px 0;">

    <div class="project-scroll">

      <table class="project-table" cellpadding="0" cellspacing="0">

        <tr>
          <th>Project</th>
          <th>Habitat Type</th>
          <th>Restoration Species</th>
          <th>Restoration Method</th>
          <th>Location</th>
          <th>Start Year</th>
        </tr>


        <#list projectRows as row>

          <#-- Case-insensitive habitat colour lookup -->
          <#assign habitat = row.Habitat_Type?string?trim>
          <#assign habitatColor = (habitatMap[habitat?lower_case])!"#999999">


          <#-- Alternating row colours -->
          <#if (row_index % 2) == 0>
            <#assign rowClass = "project-row-even">
          <#else>
            <#assign rowClass = "project-row-odd">
          </#if>


          <tr class="${rowClass}">


            <#-- Project ID and link -->
            <td style="text-align:center;">
              <#if row.Project_URL == "n/a">
                <b>${row.Project_ID}</b>
              <#else>
                <b><a href="${row.Project_URL}" target="_NEW">${row.Project_ID}</a></b>
              </#if>
            </td>


            <#-- Habitat type with colour accent matching map symbology -->
            <td style="padding:7px; vertical-align:middle; text-align:left;">

              <div style="
                border-left:4px solid ${habitatColor};
                padding-left:8px;
                line-height:1.25;
                font-size:11px;">
                ${habitat}
              </div>

            </td>


            <#-- Restoration species -->
            <td>
              <span style="font-style:italic;">
                ${row.Species}
              </span>
            </td>


            <#-- Restoration method -->
            <td>
              ${row.Restoration_Method}
            </td>


            <#-- Location and country -->
            <td>
              ${row.Location} (${row.Country})
            </td>


            <#-- Project start year -->
            <td style="text-align:center;">
              <#if row.Project_Work_Start == "Not reported">
                <span style="font-style:italic; font-size:95%; color:#666;">
                  ${row.Project_Work_Start}
                </span>
              <#else>
                ${row.Project_Work_Start}
              </#if>
            </td>


          </tr>

        </#list>

      </table>

    </div>


    <#-- Display the record limit message outside the scrollable area -->
    <#if featureCount gt maxProjects>

      <div style="padding-top:5px; font-size:90%; line-height:1.5; color:#595959;">
        <i>This information has been limited to ${maxProjects} projects. More restoration projects exist at this location.</i>
      </div>

    </#if>

  </div>

</#if>