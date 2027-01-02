set outfile [open sasa.dat w]

set sel [atomselect top "protein"]

set n [molinfo top get numframes]

for {set i 0} {$i < $n} {incr i} {

    $sel frame $i

    set sasa [measure sasa 1.4 $sel]

    puts $outfile "$i $sasa"
}

close $outfile