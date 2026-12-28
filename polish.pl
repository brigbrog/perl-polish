# Brian Brogan
# December 2026
#
# Perl Polish: A CLI application for automated code documnetation


use strict;
use warnings;

my $USAGE = "USAGE ERROR: perl polish.pl <dir or file> [--options]"; 


sub getpathtype{
	unless(@_ == 1){
		die "<isdir> takes one path as param"
	}

	my $path = $_[0];

	if (-d $path){
		return "DIRECTORY";
	}
	elsif (-f $path){
		return "FILE";
	} 
	else {
		return "UNKNOWN";
	}
}	


sub parseargs{
	
	my %arghash = ();
	my $count = 0;

	foreach my $i (@_){
		
		my $ftype = getpathtype($i);
		$arghash{$i} = $ftype;	
		$count += 1;
	}

	return (\%arghash, $count);
}


my ($arghash_ptr, $count) = parseargs(@ARGV);

print "Found $count files\n";
foreach my $key (keys %{$arghash_ptr}) {
	print "$key : $arghash_ptr->{$key}\n";
}

