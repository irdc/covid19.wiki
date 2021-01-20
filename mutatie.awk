BEGIN {
	FS = ";"
	update = 0
}

FILENAME == "varianten.csv" && FNR > 1 {
	varianten[$1, $2] = $3
}

FILENAME == "mutaties.csv" && FNR > 1 {
	mutaties[$1, $2, $3] = $3
}

index(FILENAME, ".csv") == length(FILENAME) - 3 { next }

/^## Varianten/ && update == 0 {
	update = 1
	print "## Varianten <!-- Deze sectie wordt automatisch bijgewerkt door mutatie.awk -->"

	mutatie = FILENAME
	sub(/Mutatie-/, "", mutatie)
	sub(/\.md/, "", mutatie)
	split(mutatie, a, "-")
	eiwit = a[1]
	mutatie = a[2]
	gsub("_", "/", mutatie)

	for (k in mutaties) {
		split(k, a, SUBSEP)
		if (a[2] == eiwit && a[3] == mutatie && !contains(v, a[1])) {
			v[alen(v) + 1] = a[1]
		}
	}

	sort(v, alen(v))
	for (i = 1; i <= alen(v); i++) {
		print "* [" v[i] "](Variant-" v[i] ")"

		for (k in mutaties) {
			split(k, a, SUBSEP)
			if (isparent(a[1], v[i], varianten) && !contains(c, a[1])) {
				c[alen(c) + 1] = a[1]
			}
		}

		l = alen(c)
		sort(c, l)
		for (j = 1; j <= l; j++) {
			print "  * [" c[j] "](Variant-" c[j] ")"
			delete c[j]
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
