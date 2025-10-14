on *:TEXT:!msg *:#albachat:{
  if ($nick != $me) {
    var %found 0
    var %i 1
    while (%i <= $nick(#albachat,0)) {
      if ($nick(#albachat,%i) == $2) || ($nick(#albachat,%i) == $2-) { 
        %found = 1
        break
      }
      inc %i
    }
    if (%found) {
      mode $chan +b ~t:1: $+ $nick $+ *
      msg $chan $nick provoni /msg $2 mesazhin dhe perdorni !msg per nicka qe nuk jane online.
      msg $chan $nick ju jeni bllokuar per 1 minute ne #AlbaChat
    }
  }
}
