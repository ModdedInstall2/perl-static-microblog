#!/usr/bin/perl
#
# Written entirely by my own two hands in VSCodium. Covered in my blood, sweat, tears, and other fluids.
# I am a real human. Source: trust me bro
#
# Licensed under the GNU General Public License, a copy of which is included with this repository.
#

package Postmaker;

use strict;
use warnings;

# Import pmarkdown so we can use it to convert our blogposts into HTML.
use Markdown::Perl;

# Necessary module (to my knowledge) for using the template.
use File::Copy;

# Expose the parse subroutine to be run externally.
# I don't actually know if I need to do this, but it can't hurt, can it?
use Exporter;
our @ISA    = qw(Exporter);
our @EXPORT = qw(parse);

sub parse {
    # We need to pass a file path to the function so it can do things.
    my ($path) = @_;
    if (defined $path) {

        # We need to specify what image paths look like.
        my $image = "!\[.\]\(.\.(jpeg|jpg|png|webp|gif|apng|heic|heif)\)";

        # First, we apply our custom parsing to the post.
        # This assumes that the post follows a very particular format -
        # namely, that all images and videos are stored in the same folder.
        # ...Huh, I guess it wasn't that particular after all.
        #
        # I recommend naming all uploaded files as follows:
        # YYYY-MM-DD HH.MM ##.md
        # wherein ## is the post number from that specific minute, starting at 00
        # and theoretically capping off at 99 (although that would require you
        # to upload a file every 0.6 seconds, because it goes back to 00 at the
        # next minute, so... yeah, it's fine).
        # This is just to make sorting them in chronological order easier,
        # and the project is written under that assumption, but if you want
        # to do something else, be my guest. It's your blog, after all. :)

        # Open the file. If it exists, that is.
        open(my $f, "+<", $path)
            or die "Can't open +< $path: $!";

        # Pulled this snippet from StackOverflow for debugging purposes.
        # https://stackoverflow.com/questions/953707/in-perl-how-can-i-read-an-entire-file-into-a-string#953885
        my $document = do {
            local $/ = undef;
            <$f>;
        };

        # Clean up any image paths.
        #if (index(/$image/gc, $f) != -1) {
        #
        #}
        # Convert resulting file to HTML
        my $converter = Markdown::Perl->new();
        $converter->set_mode("cmark");
        my $html = $converter->convert($document);

        # Get new file name
        $path =~ s/.md//;
        
        # Make the webpage
        copy("template.html", "$path.html") or die "Document creation failed: $!";
        #print $html;

    } else {
        die "You need to pass an absolute file path for this subroutine to work.\n$!";
    }
}

1;