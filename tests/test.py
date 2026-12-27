import marimo

__generated_with = "0.26.1"
app = marimo.App(width="medium")

with app.setup:
    import marimo as mo
    import math


@app.cell
def _(math):
    base = 6
    doubled = base * 2
    circle_area = math.pi * 2**2
    summary = {"base": base, "doubled": doubled, "circle_area": circle_area}
    summary
    return base, circle_area, doubled


@app.cell
def _(doubled):
    squared = doubled**2
    squared
    return (squared,)


@app.cell
def _(mo, squared):
    mo.md(f"## Parser smoke test\n\n`doubled` is **{squared}**.")
    return


@app.function
def add(left, right):
    return left + right


@app.class_definition()
class SmokeTest:
    def __init__(self, value):
        self.value = value

    def get_value(self):
        return self.value


if __name__ == "__main__":
    app.run()
