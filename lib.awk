function url(s) {
	gsub(":", "%3A", s)
	gsub("/", "_", s)
	return s
}

function alen(a,		i, len) {
	len = 0
	for (i in a) len += 1
	return len
}

function contains(a, v,		i) {
	for (i in a) {
		if (a[i] == v) {
			return 1 == 1
		}
	}
	return 1 == 0
}

function sort(a, n,		i, j, hold) {
	a[0] = ""
	for(i = 2; i <= n; i++) {
		j = i
		hold = a[j]
		while (a[j - 1] > hold) {
			j--
			a[j + 1] = a[j]
		}
		a[j] = hold
	}
	delete a[0]
}

function num(s) {
	gsub(/^[^0-9]+/, "", s)
	gsub(/[^0-9]+.*$/, "", s)
	return s * 1
}

function sortnum(a, n,		i, j, hold) {
	a[0] = ""
	for(i = 2; i <= n; i++) {
		j = i
		hold = a[j]
		while (num(a[j - 1]) > num(hold)) {
			j--
			a[j + 1] = a[j]
		}
		a[j] = hold
	}
	delete a[0]
}

function isparent(c, p, rel,	k, a) {
	if ((c SUBSEP p) in rel)
		return 1 == 1

	for (k in rel) {
		split(k, a, SUBSEP)
		if (a[2] == p && isparent(c, a[1], rel))
			return 1 == 1
	}

	return 1 == 0
}
