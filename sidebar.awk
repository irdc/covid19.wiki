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

/^\*/ {
	update = 0
}

/^\* Varianten/ && update == 0 {
	update = 1
	print "* Varianten <!-- Deze sectie wordt automatisch bijgewerkt door sidebar.awk -->"

	for (k in varianten) {
		split(k, a, SUBSEP)
		v[alen(v) + 1] = a[1]
	}

	sort(v, alen(v))
	for (i = 1; i <= alen(v); i++)
		print "  * [" v[i] "](Variant-" v[i] ")"

	next
}

/^\* Mutaties/ && update == 0 {
	update = 1
	print "* Mutaties <!-- Deze sectie wordt automatisch bijgewerkt door sidebar.awk -->"

	for (k in mutaties) {
		split(k, a, SUBSEP)
		if (!contains(e, a[2])) e[alen(e) + 1] = a[2]
	}

	sort(e, alen(e))
	for (i = 1; i <= alen(e); i++) {
		print "  * [" e[i] "](Eiwit-" e[i] ")"

		for (k in mutaties) {
			split(k, a, SUBSEP)
			if (a[2] == e[i] && !contains(m, a[3]))
				m[alen(m) + 1] = a[3]
		}

		sortnum(m, alen(m))
		l = alen(m)
		for (j = 1; j <= l; j++) {
			print "    * [" m[j] "](Mutatie-" e[i] "-" url(m[j]) ")"
			delete m[j]
		}
	}

	next
}

update == 0 {
	print
}
