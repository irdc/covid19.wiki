BEGIN {
	FS = ";"
	update = 0
}

FILENAME == "mutaties.csv" && FNR > 1 {
	mutaties[$1, $2, $3] = $3
}

FILENAME == "mutaties.csv" { next }

/^## Varianten/ && update == 0 {
	update = 1
	print "## Varianten <!-- Deze sectie wordt automatisch bijgewerkt door mutatie.awk -->"

	mutatie = FILENAME
	sub(/Mutatie-/, "", mutatie)
	sub(/\.md/, "", mutatie)
	split(mutatie, a, "-")
	eiwit = a[1]
	mutatie = a[2]

	for (k in mutaties) {
		split(k, a, SUBSEP)
		if (a[2] == eiwit && a[3] == mutatie && !contains(varianten, a[1])) {
			varianten[alen(varianten) + 1] = a[1]
		}
	}

	sort(varianten, alen(varianten))
	for (i = 1; i <= alen(varianten); i++) {
		print "* [" varianten[i] "](Variant-" varianten[i] ")"

		for (k in mutaties) {
			split(k, a, SUBSEP)
			if (index(a[1], varianten[i]) == 1 && a[1] != varianten[i] && !contains(v, a[1])) {
				v[alen(v) + 1] = a[1]
			}
		}

		l = alen(v)
		for (j = 1; j <= l; j++) {
			print "  * [" v[j] "](Variant-" v[j] ")"
			delete v[j]
		}
	}
	print ""

	next
}

/^#/ {
	update = 0
}

update == 0 {
	print
}
