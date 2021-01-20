VARIANTEN := $(shell awk -F ';' 'FNR > 1 { print "Variant-" $$1 ".md" }' mutaties.csv | sort | uniq)
MUTATIES := $(shell awk -F ';' 'function u(s) { gsub("/", "_", s); return s } FNR > 1 { print "Mutatie-" $$2 "-" u($$3) ".md" }' mutaties.csv | sort | uniq)

all: _Sidebar.md $(VARIANTEN) $(MUTATIES)

_Sidebar.md: mutaties.csv sidebar.awk lib.awk
	awk -f lib.awk -f sidebar.awk mutaties.csv _Sidebar.md > _Sidebar.md.new && mv _Sidebar.md.new _Sidebar.md

Variant-%.md: mutaties.csv variant.awk lib.awk
	test -f $@ || echo '## Mutaties' > $@
	awk -f lib.awk -f variant.awk mutaties.csv $@ > $@.new && mv $@.new $@

Mutatie-%.md: mutaties.csv mutatie.awk lib.awk
	test -f $@ || echo '## Varianten' > $@
	awk -f lib.awk -f mutatie.awk mutaties.csv $@ > $@.new && mv $@.new $@
