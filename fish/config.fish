# Disable the default Fish greeting
set -U fish_greeting

# Run your minimal fastfetch
fastfetch

# Add a spacer, then print a literature quote in bold green
echo ""
set_color -o green
fortune literature
set_color normal
echo ""
