(function($) {

  $(function(){

    var jcrop_api;
    var bounds, boundx, boundy;

    $('#profile_photo_cropbox').Jcrop({
      onChange: showPreview,
      onSelect: showPreview,
      aspectRatio: 1
    },function(){
      jcrop_api = this;
      bounds = jcrop_api.getBounds();
      boundx = bounds[0];
      boundy = bounds[1];

      var size = Math.min(boundx, boundy);
      var l = (boundx - size) / 2;
      var t = (boundy - size) / 2;
      jcrop_api.setSelect([ l, t, l + size, t + size ]);
    });

    function showPreview(coords)
    {
      if (parseInt(coords.w) > 0)
      {
        var rx = 100 / coords.w;
        var ry = 100 / coords.h;

        $('#profile_photo_preview').css({
          width: Math.round(rx * boundx) + 'px',
          height: Math.round(ry * boundy) + 'px',
          marginLeft: '-' + Math.round(rx * coords.x) + 'px',
          marginTop: '-' + Math.round(ry * coords.y) + 'px'
        });

        $('#x').val(coords.x);
        $('#y').val(coords.y);
        $('#w').val(coords.w);
        $('#h').val(coords.h);
      }
    };

  });

}(jQuery));
