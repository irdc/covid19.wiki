BEGIN {
	FS = ";"
	update = 0
}

FILENAME == "mutaties.csv" && FNR > 1 {
	mutaties[$1, $2, $3] = $3
}

FILENAME == "mutaties.csv" { next }

/^## Mutaties/ && update == 0 {
	update = 1
	print "## Mutaties <!-- Deze sectie wordt automatisch bijgewerkt door variant.awk -->"

	variant = FILENAME
	sub(/Variant-/, "", variant)
	sub(/\.md/, "", variant)

	for (k in mutaties) {
		if (substr(k, 1, length(variant) + 1) == variant SUBSEP) {
			split(k, a, SUBSEP)
			if (!contains(eiwitten, a[2])) eiwitten[alen(eiwitten) + 1] = a[2]
		}
	}

	sort(eiwitten, alen(eiwitten))
	for (i = 1; i <= alen(eiwitten); i++) {
		print "* [" eiwitten[i] "](Eiwit-" eiwitten[i] ")"

		for (k in mutaties) {
			if (k == variant SUBSEP eiwitten[i] SUBSEP mutaties[k])
				m[alen(m) + 1] = mutaties[k]
		}

		sortnum(m, alen(m))
		l = alen(m)
		for (j = 1; j <= l; j++) {
			print "  * [" m[j] "](Mutatie-" eiwitten[i] "-" url(m[j]) ")"
			delete m[j]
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
