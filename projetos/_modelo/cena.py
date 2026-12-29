from manim import FadeIn, Scene, Text


class Cena(Scene):
    def construct(self):
        titulo = Text("Novo projeto")
        self.play(FadeIn(titulo))
        self.wait()
