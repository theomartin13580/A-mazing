.PHONY: all install run debug clean lint lint-strict

all: install

install:
	pip install -r requirements.txt

run:
	python a_maze_ing.py config.txt

debug:
	python -m pdb a_maze_ing.py config.txt

clean:
	rm -rf __pycache__ .mypy_cache *.pyc
	find . -name "*.pyc" -delete
	find . -name "__pycache__" -type d -delete

lint:
	flake8 .
	python3 -m mypy . --warn-return-any --warn-unused-ignores --ignore-missing-imports --disallow-untyped-defs --check-untyped-defs

lint-strict:
	flake8 .
	python3 -m mypy . --strict