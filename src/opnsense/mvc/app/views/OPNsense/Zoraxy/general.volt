<!-- Navigation bar -->
<ul class="nav nav-tabs" data-tabs="tabs" id="maintabs">
  <li class="active">
    <a data-toggle="tab" href="#general">{{ lang._("General") }}</a>
  </li>
</ul>

<div class="tab-content content-box tab-content">
  <div id="general" class="tab-pane fade in active">
    <div class="content-box" style="padding-bottom: 1.5em">
      {{ partial("layout_partials/base_form",['fields':generalForm,'id':'frm_general_settings'])}}
      <div class="col-md-12">
        <br />
        <button class="btn btn-primary" id="saveAct" type="button">
          <b>{{ lang._("Save") }}</b> <i id="saveAct_progress"></i>
        </button>
      </div>
    </div>
  </div>
</div>

<section class="page-content-main">
  <div class="content-box">
    <div class="col-md-12">
      <br />
      <button class="btn btn-secondary" id="updateAct" type="button">
        <b>{{ lang._("Update GeoIP Data") }}</b>
        <i id="updateAct_progress"></i>
      </button>
      <br /><br />
    </div>
  </div>
</section>

<script>
  $(document).ready(function () {
    var data_get_map = { frm_general_settings: "/api/zoraxy/general/get" };
    mapDataToFormUI(data_get_map).done(function (data) {
      formatTokenizersUI();
      $(".selectpicker").selectpicker("refresh");
    });

    updateServiceControlUI("zoraxy");

    $("#saveAct").click(function () {
      saveFormToEndpoint(
        (url = "/api/zoraxy/general/set"),
        (formid = "frm_general_settings"),
        (callback_ok = function () {
          $("#saveAct_progress").addClass("fa fa-spinner fa-pulse");
          ajaxCall(
            (url = "/api/zoraxy/service/reconfigure"),
            (sendData = {}),
            (callback = function (data, status) {
              updateServiceControlUI("zoraxy");
              $("#saveAct_progress").removeClass("fa fa-spinner fa-pulse");
            })
          );
        })
      );
    });

    $("#updateAct").click(function () {
      $("#updateAct_progress").addClass("fa fa-spinner fa-pulse");
      ajaxCall(
        (url = "/api/zoraxy/service/update_geoip"),
        (formid = "frm_general_settings"),
        (callback_ok = function () {
          $("#updateAct_progress").removeClass("fa fa-spinner fa-pulse");
        })
      );
    });
  });
</script>
