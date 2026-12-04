load("encoding/base64.star", "base64")
load("render.star", "render")
load("time.star", "time")

CJK_GREETING = "iVBORw0KGgoAAAANSUhEUgAAAEAAAAAgCAYAAACinX6EAAAAAXNSR0IArs4c6QAAAARnQU1BAACxjwv8YQUAAAAJcEhZcwAADsMAAA7DAcdvqGQAAACvSURBVGhD7ZFRCoVQCETbXfuH9tOjD2E4eLVLUT2YA4Izek1pWYwxxhhjjPkU+7bulf579KDsOHrUweFXwf5pOJBxd9/Z0HmRf4puseoIHhlel2f6NUaL8E8ytIfvujzTl+GCjNk+7a+8yDmHM+kxdP6jdB/P6uqxXh1UvXuNbpGsPjok8u6NavqP0y2gi2qM6vTPaNam4XJXg7NVk+xNkM3MvPBVG2OMMcYYY8zBD2rWBW5yyicJAAAAAElFTkSuQmCC"

def main():
    now = time.now()
    minute = int(now.format("04"))
    second = int(now.format("05"))
    slot = minute * 2 + second // 30

    greetings = [
        "Three Kings Day",
        "Dia de Reyes",
        "Bonne Epiphanie",
        "Dreikoenigstag",
        "Buona Epifania",
        "Dia de Reis",
        "Богоявление",
        "三王节快乐",
    ]

    colors = ["#FFD447", "#B58CFF", "#FFFFFF", "#35BDF2", "#FF5555", "#32D6C5"]
    index = slot % len(greetings)
    greeting = greetings[index]
    color = colors[(slot * 5 + 1) % len(colors)]
    if index == 7:
        content = render.Image(src = base64.decode(CJK_GREETING))
    else:
        font = "5x8" if index == 6 else "CG-pixel-3x5-mono"
        content = render.Text(greeting, font = font, color = color)

    return render.Root(
        child = render.Box(
            width = 64,
            height = 32,
            color = "#000000",
            child = render.Column(
                children = [content],
                expanded = True,
                main_align = "center",
                cross_align = "center",
            ),
        ),
    )
