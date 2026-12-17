import json
import tkinter as tk
from pathlib import Path

import clips

# --- wczytanie plików ---
folder = Path(__file__).parent
texts = json.loads((folder.parent / "texts.json").read_text(encoding="utf-8"))

env = clips.Environment()
env.load(str(folder / "rules.clp"))

current = None


def get_facts(template_name):
    return [f for f in env.facts() if f.template.name == template_name]


def show():
    global current

    for widget in options_frame.winfo_children():
        widget.destroy()

    careers = get_facts("career")
    if careers:
        career_id = careers[0]["id"]
        label.config(text=texts["window"]["result"] + "\n" + texts["careers"][career_id])
        next_button.config(state="disabled")
        return

    question_id = get_facts("ask")[0]["question"]
    current = [q for q in get_facts("question") if q["id"] == question_id][0]
    label.config(text=texts["questions"][question_id])

    selected.set("")
    for option in current["options"]:
        option_text = texts["answers"][option]
        tk.Radiobutton(options_frame, text=option_text, value=option, variable=selected, tristatevalue="brak").pack(anchor="w")

    next_button.config(state="normal")


def next_question():
    answer = selected.get()
    if answer == "":
        return

    env.find_template("answer").assert_fact(
        question=current["id"],
        value=clips.Symbol(answer))
    env.run()
    show()


def restart():
    env.reset()
    env.run()
    show()


# --- okno ---
window = tk.Tk()
window.title(texts["window"]["title"])
window.geometry("600x400")

label = tk.Label(window, font=("Arial", 16), wraplength=550, justify="left")
label.pack(pady=20, padx=20, anchor="w")

options_frame = tk.Frame(window)
options_frame.pack(padx=20, anchor="w")

selected = tk.StringVar()

next_button = tk.Button(window, text=texts["window"]["next"], command=next_question)
next_button.pack(pady=20)
tk.Button(window, text=texts["window"]["restart"], command=restart).pack()

restart()
window.mainloop()