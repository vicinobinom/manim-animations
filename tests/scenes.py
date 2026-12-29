from manim import BLUE, Create, MathTex, Scene, Square, Tex, Text, Write, DOWN, UP


class ShapesAndText(Scene):
    def construct(self):
        self.play(Create(Square(color=BLUE)))
        self.play(Write(Text("Pango text").to_edge(DOWN)))


class Latex(Scene):
    def construct(self):
        formula = MathTex(r"\int_0^1 x^2 \, dx = \frac{1}{3}")
        structure = MathTex(r"\mathbb{R}, \mathfrak{g}, \mathcal{C}").to_edge(UP)
        text = Tex(r"\LaTeX{} works").to_edge(DOWN)
        self.play(Write(formula), Write(structure), Write(text))
        self.wait()
