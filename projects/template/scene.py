from manim import FadeIn, Scene, Text


class MainScene(Scene):
    def construct(self):
        title = Text("New project")
        self.play(FadeIn(title))
        self.wait()
