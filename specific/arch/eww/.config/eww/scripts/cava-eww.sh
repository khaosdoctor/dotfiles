#!/bin/bash
# cava raw ascii "1;0;3;...;" -> JSON int array "[1,0,3,...]" for (deflisten cava-data).
# Edge fade opacities live in eww.yuck, they only depend on the bar index.
cava -p ~/.config/eww/scripts/cava-eww.conf 2>/dev/null |
  sed -u 's/;$//; s/;/,/g; s/^/[/; s/$/]/'
