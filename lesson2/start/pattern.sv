// TEST PATTERN. Everything you need is in this file.
//
// This decides the color of one spot on a real 1920 x 1080 picture.
// x runs 0 to 1919, left to right. y runs 0 to 1079, top to bottom.
// Each color is 1 for on or 0 for off, and they mix like colored lights:
//   red + green = yellow    red + blue = magenta
//   green + blue = cyan     all three = white     none = black
module pattern (
    input  logic [11:0] x,
    input  logic [11:0] y,
    output logic        red,
    output logic        green,
    output logic        blue
);

    // Write one assign for each color here.


endmodule
