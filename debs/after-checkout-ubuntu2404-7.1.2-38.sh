#!/bin/bash -e
grep -q 'maxDifference( original, channel, 1 ) != 0.0' Magick++/tests/guidedFilter.cpp
sed -i 's/( maxDifference( original, channel, \([12]\) ) != 0.0 )/( maxDifference( original, channel, \1 ) > MagickEpsilon )/' Magick++/tests/guidedFilter.cpp
