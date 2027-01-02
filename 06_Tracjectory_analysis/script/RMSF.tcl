set out_file [open RMSF.dat w]
set sel [atomselect top "name CA"]
puts $out_file [measure rmsf $sel first 0 last 999 step 1]
close $out_file

