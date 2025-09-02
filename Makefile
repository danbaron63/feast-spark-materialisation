.PHONY: run
run: install plan apply materialize

.PHONY: install
install:
	uv venv
	uv run sync

.PHONY: plan
plan:
	cd feature_repo && uv run feast plan

.PHONY: apply
apply:
	cd feature_repo && uv run feast apply

.PHONY: materialize
materialize:
	cd feature_repo && uv run materialize.py

.PHONY: clean
clean:
	rm -rf .venv
