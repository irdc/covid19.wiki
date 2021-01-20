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

/^## Mutaties/ && update == 0 {
	update = 1
	print "## Mutaties <!-- Deze sectie wordt automatisch bijgewerkt door variant.awk -->"

	variant = FILENAME
	sub(/Variant-/, "", variant)
	sub(/\.md/, "", variant)

	for (k in mutaties) {
		split(k, a, SUBSEP)
		if (variant == a[1] || isparent(variant, a[1], varianten)) {
			if (!contains(eiwitten, a[2])) eiwitten[alen(eiwitten) + 1] = a[2]
		}
	}

	sort(eiwitten, alen(eiwitten))
	for (i = 1; i <= alen(eiwitten); i++) {
		print "* [" eiwitten[i] "](Eiwit-" eiwitten[i] ")"

		for (k in mutaties) {
			split(k, a, SUBSEP)
			if ((variant == a[1] || isparent(variant, a[1], varianten)) && a[2] == eiwitten[i])
				m[alen(m) + 1] = mutaties[k] SUBSEP a[1]
		}

		sortnum(m, alen(m))
		l = alen(m)
		for (j = 1; j <= l; j++) {
			split(m[j], a, SUBSEP)
			via = a[2] != variant ? (" *(via [" a[2] "](Variant-" a[2] "))*") : ""
			print "  * [" a[1] "](Mutatie-" eiwitten[i] "-" url(a[1]) ")" via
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
