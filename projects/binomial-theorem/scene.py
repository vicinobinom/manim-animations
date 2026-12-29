from manim import BLUE, YELLOW, MathTex, Scene, Write


class BinomialTheorem(Scene):
    def construct(self):
        formula = MathTex(
            r"(x + y)^n = \sum_{k=0}^{n} \binom{n}{k} x^{n-k} y^{k}",
            substrings_to_isolate=["x", "y"],
        )
        formula.set_color_by_tex("x", BLUE)
        formula.set_color_by_tex("y", YELLOW)
        formula.scale(1.3)

        self.play(Write(formula), run_time=4)
        self.wait(2)
