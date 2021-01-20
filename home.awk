function dump(variant, prefix,		k, a) {
	via = ""
	for (k in varianten) {
		split(k, a, SUBSEP)
		if (a[1] == variant) {
			via = varianten[k]
			break
		}
	}

	print prefix "* [" variant "](Variant-" variant ")" (via != ""? " *(" via ")*" : "")

	for (k in varianten) {
		split(k, a, SUBSEP)
		if (a[2] == variant)
			dump(a[1], prefix "  ")
	}
}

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

/^# Varianten/ && update == 0 {
	update = 1
	print "# Varianten <!-- Deze sectie wordt automatisch bijgewerkt door variant.awk -->"

	for (k in varianten) {
		split(k, a, SUBSEP)
		if (a[2] == "")
			dump(a[1], "")
	}

	next
}

/^#/ {
	update = 0
}

update == 0 {
	print
}
