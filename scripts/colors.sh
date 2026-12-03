#!/usr/bin/env bash
# Print the 16 ANSI colors (normal + bright) as swatches and as text.
names=(black red green yellow blue magenta cyan white)
for row in 0 1; do
  base=$((row*8)); [ $row = 0 ] && label="normal " || label="bright "
  for i in {0..7}; do printf "\e[48;5;%dm      \e[0m" $((base+i)); done; echo "  $label swatches"
  for i in {0..7}; do printf "\e[%dm%-6s\e[0m" $((row*60+30+i)) "${names[$i]}"; done; echo "  $label text"
done
echo; printf "\e[1mbold\e[0m \e[3mitalic\e[0m \e[4munderline\e[0m \e[2mdim\e[0m \e[7minverse\e[0m\n"
