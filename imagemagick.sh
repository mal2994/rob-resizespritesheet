echo "manually copy paste your command"
return -1

# Use imagemagick to remap a 128x128 spritesheet to the PICO-8 color map
convert bgchg.png -dither none -remap pico-8-8x.png recolor.png

# change transparent background to black
convert minimal_8_v1.3.png -background black -alpha remove bgchg.png

# use image magick to break an image into smaller images no bigger than 128x128 pixels
convert bgchg.png -crop 128x128 +repage +adjoin splits_%d.png