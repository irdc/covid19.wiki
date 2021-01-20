VARIANTEN := $(shell awk -F ';' 'FNR > 1 { print "Variant-" $$1 ".md" }' varianten.csv | sort | uniq)
MUTATIES := $(shell awk -F ';' 'function u(s) { gsub("/", "_", s); return s } FNR > 1 { print "Mutatie-" $$2 "-" u($$3) ".md" }' mutaties.csv | sort | uniq)

all: _Sidebar.md Home.md $(VARIANTEN) $(MUTATIES)

_Sidebar.md: mutaties.csv varianten.csv sidebar.awk lib.awk
	awk -f lib.awk -f sidebar.awk varianten.csv mutaties.csv _Sidebar.md > _Sidebar.md.new && mv _Sidebar.md.new _Sidebar.md

Home.md: mutaties.csv varianten.csv home.awk lib.awk
	awk -f lib.awk -f home.awk varianten.csv mutaties.csv Home.md > Home.md.new && mv Home.md.new Home.md

Variant-%.md: mutaties.csv varianten.csv variant.awk lib.awk
	test -f $@ || echo '## Mutaties' > $@
	awk -f lib.awk -f variant.awk varianten.csv mutaties.csv $@ > $@.new && mv $@.new $@

Mutatie-%.md: mutaties.csv varianten.csv mutatie.awk lib.awk
	test -f $@ || echo '## Varianten' > $@
	awk -f lib.awk -f mutatie.awk varianten.csv mutaties.csv $@ > $@.new && mv $@.new $@
