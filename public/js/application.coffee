# coffee -o public/js -w public/js/*.coffee
$ ->
  $("form").submit ->
    text = $("#text").val()
    location.href = "/" + encodeURIComponent(text)
    false
