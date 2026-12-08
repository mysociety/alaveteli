// Initialize popover elements
$(document).ready(function(){
  $('[rel="popover"]').popover();
});

(function() {
  jQuery(function() {
    $('.locales a:first').tab('show');
    $('.accordion-body').on('hidden', function() {
      return $(this).prev().find('i.icon-chevron-down').first().removeClass().addClass('icon-chevron-right');
    });
    $('.accordion-body').on('shown', function() {
      return $(this).prev().find('i.icon-chevron-right').first().removeClass().addClass('icon-chevron-down');
    });
    $('.toggle-hidden').on('click', function() {
      $(this).parents('td').find('div:hidden').show();
      return false;
    });
    $('#request_hidden_user_explanation_reasons').on('click', 'input', function() {
      var info_request_id, message;
      if (this.value === '') {
        $('#request_hidden_user_notify, #request_hidden_user_subject, #request_hidden_user_explanation, #request_hidden_user_prominence_reason, #request_hide_button').hide();
        return;
      }
      $('#request_hidden_user_notify, #request_hidden_user_prominence_reason, #request_hide_button').show();
      $('#request_hidden_user_subject, #request_hidden_user_explanation').toggle($('#request_hidden_user_notify_field').is(':checked'));
      info_request_id = $('#hide_request_form').attr('data-info-request-id');
      message = $(this).attr('data-message');
      $('#request_hidden_user_explanation_field').val("[loading default text...]");
      return $.ajax("/hidden_user_explanation?message=" + message + "&info_request_id=" + info_request_id, {
        type: "GET",
        dataType: "json",
        error: function(data, textStatus, jqXHR) {
          return $('#request_hidden_user_explanation_field').val("Error: " + textStatus);
        },
        success: function(data, textStatus, jqXHR) {
          $('#request_hidden_user_explanation_field').val(data.explanation);
          $('#request_hidden_user_prominence_reason_field').val(data.prominence_reason);
        }
      });
    });
    $('#request_hidden_user_notify_field').on('change', function() {
      $('#request_hidden_user_subject, #request_hidden_user_explanation').toggle(this.checked);
    });
    $('#incoming_messages').on('change', 'input[class=delete-checkbox]', function() {
      var selected;
      selected = $('#ids').val() !== "" ? $('#ids').val().split(',') : [];
      if (this.checked) {
        selected.push(this.value);
        $('#ids').val(selected.join(','));
        return $('input[value="Delete selected messages"]').attr("disabled", false);
      } else {
        selected = selected.filter((function(_this) {
          return function(e) {
            return e !== _this.value;
          };
        })(this));
        $('#ids').val(selected.join(','));
        if ($('#ids').val() === "") {
          return $('input[value="Delete selected messages"]').attr("disabled", true);
        }
      }
    });
    return $('[data-dismiss]').on('click', function() {
      var parent;
      console.log('click');
      parent = $(this).parents("." + ($(this).data('dismiss')));
      return parent.hide('slow');
    });
  });

}).call(this);

$(function() {
  $('.select_all').click(function (event) {
    var selectables = $("input[name='" + $(this).data('target') + "']");
    var state = $(this).data('state');

    if (state == "unchecked") {
      selectables.each(function () {
        $(this).prop('checked', true);
      });

      $(this).data('state', 'checked');
      $(this).text("Deselect all");
      return false;
    } else {
      selectables.each(function () {
        $(this).prop('checked', false);
      });

      $(this).data('state', 'unchecked');
      $(this).text("Select all");
      return false;
    }
  });

  return false;
});
