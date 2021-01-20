all: _Sidebar.md B.*.md

_Sidebar.md: mutaties.csv sidebar.awk lib.awk
	awk -f lib.awk -f sidebar.awk mutaties.csv _Sidebar.md > _Sidebar.md.new && mv _Sidebar.md.new _Sidebar.md

B.*.md: mutaties.csv variant.awk lib.awk
	awk -f lib.awk -f variant.awk mutaties.csv $@ > $@.new && mv $@.new $@
