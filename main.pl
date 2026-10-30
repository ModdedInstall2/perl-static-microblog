#!/usr/bin/perl
use strict;
use warnings;
use FindBin qw($RealBin);
use lib ($RealBin);
use postmaker;

Postmaker::parse("/home/takashi/Documents/perl-static-microblog/test.md");
exit;