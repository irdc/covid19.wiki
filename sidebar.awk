BEGIN {
	FS = ";"
	update = 0
}

FILENAME == "mutaties.csv" && FNR > 1 {
	if (!contains(varianten, $1)) varianten[alen(varianten) + 1] = $1
	if (!contains(eiwitten, $2)) eiwitten[alen(eiwitten) + 1] = $2
	mutaties[$2, $3] = $3
}

FILENAME == "mutaties.csv" { next }

/^\*/ {
	update = 0
}

/^\* Varianten/ && update == 0 {
	update = 1
	print "* Varianten <!-- Deze sectie wordt automatisch bijgewerkt door sidebar.awk -->"

	sort(varianten, alen(varianten))
	for (i = 1; i <= alen(varianten); i++)
		print "  * [" varianten[i] "](Variant-" varianten[i] ")"

	next
}

/^\* Mutaties/ && update == 0 {
	update = 1
	print "* Mutaties <!-- Deze sectie wordt automatisch bijgewerkt door sidebar.awk -->"

	sort(eiwitten, alen(eiwitten))
	for (i = 1; i <= alen(eiwitten); i++) {
		print "  * [" eiwitten[i] "](Eiwit-" eiwitten[i] ")"

		for (k in mutaties) {
			if (k == eiwitten[i] SUBSEP mutaties[k])
				m[alen(m) + 1] = mutaties[k]
		}

		sortnum(m, alen(m))
		l = alen(m)
		for (j = 1; j <= l; j++) {
			print "    * [" m[j] "](Mutatie-" eiwitten[i] "-" url(m[j]) ")"
			delete m[j]
		}
	}

	next
}

update == 0 {
	print
}
