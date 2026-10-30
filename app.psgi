#!/usr/bin/perl
#
# Local webserver - this will serve the blog to localhost, which Cloudflare can then be pointed to.
# I definitely didn't rip this verbatim from https://learn.perl.org/examples/static_server.html
# 
# ...but, you know, if I did, I would need to clarify that it's licensed under Creative Commons
# Attribution-NonCommercial-NoDerivatives 3.0. http://creativecommons.org/licenses/by-nc-nd/3.0/us/
#
#
# Just a quick outline of how this works, because it confused me so much when I first encountered it:
#
# - This script uses the Plack module. Plack is a Perl module that does a lot of cool webserver
#   stuff to make publishing web applications easier. Plack is thus required to run it, and can
#   be found at https://plackperl.org/.
# - The default path listed on line 33 points to wherever your blog's public folder is, because this is
#   included in a static blog repo for use in a static blog, but you can change it to whatever you
#   need if you want to use this script elsewhere.
# - To run this script, you need to run the following command in a terminal:
#   plackup --port <WhateverUnusedPortYouWant> --host 127.0.0.1 /path/to/app.psgi
#                  (I use 1639 because reasons)
#
# And that's all you actually need to know for this specific use case! Have fun!
# -- Takashi :)
#

use strict;
use warnings;

# Serve static files from document root with a directory index
# app.psgi
use Plack::App::Directory;
my $app = Plack::App::Directory->new({ 
                root => "/path/to/htdocs" 
            })->to_app;
