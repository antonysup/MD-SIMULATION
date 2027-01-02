set outfile [open rgyr.txt w]
set nf [molinfo top get numframes]
set all [atomselect top "not water"]
for {set i 0} {$i<$nf} {incr i} {
$all frame $i
set Rg [measure rgyr $all]
puts $outfile "$i,$Rg"
}
close $outfile



