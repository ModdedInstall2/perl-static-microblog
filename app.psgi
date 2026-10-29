#!/usr/bin/perl
#
# Local webserver - this will serve the blog to localhost, which Cloudflare can then be pointed to.
# I definitely didn't rip this verbatim from https://learn.perl.org/examples/static_server.html
# 
# ...but, you know, if I did, I would need to clarify that it's licensed under Creative Commons
# Attribution-NonCommercial-NoDerivatives 3.0. http://creativecommons.org/licenses/by-nc-nd/3.0/us/
#

use strict;
use warnings;

# Serve static files from document root with a directory index
# app.psgi
use Plack::App::Directory;
my $app = Plack::App::Directory->new({ 
                root => "/path/to/htdocs" 
            })->to_app;
