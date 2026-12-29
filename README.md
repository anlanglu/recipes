# Recipes in LaTeX

Every recipe is built from **components**: small files that each hold one part of a dish
(its shopping items, its steps and any tips). A recipe file just lists which parts it uses,
so you can reuse the dumpling dough with a new filling, the cauliflower sauce with other
pasta, and so on.

## Folders

- `recipe.sty`: the shared look (brown highlighted amounts, shopping list, numbered steps) and the component commands.
- `components/en/`, `components/zh/`: one file per part, in English and Chinese. Same file name in both folders.
- `recipes/`: one short file per dish. A Chinese version is named with the Chinese dish name, not pinyin (`recipes/三鲜水饺.tex` builds `pdf/三鲜水饺.pdf`).
- `photos/`: pictures used by `\RecipePhoto`.
- `pdf/`: the rendered recipes.
- `build.sh`: builds everything in `recipes/` into `pdf/`.

## Parts you have now

| Part | What it is |
|---|---|
| `dumpling-dough` | Hand-made wrapper dough (425 g flour, enough for 48) |
| `dumpling-wrappers` | Cut and roll the dough into 48 rounds of 8 cm |
| `dumpling-fold` | Fill and pleat (works with any filling) |
| `dumpling-boil` | Boil in two batches, vinegar to serve, freezing tip |
| `huajiao-water` | 花椒水, about 60 g |
| `sanxian-filling` | 三鲜 pork, shrimp, chive and egg filling (uses 花椒水) |
| `pork-cabbage-filling` | 猪肉白菜 pork and napa cabbage filling (uses 花椒水) |
| `galbi-sauce` | Pear and soy braising sauce |
| `galbi-sear` | Sear ribs, sauté onion and garlic |
| `galbi-braise` | Oven braise at 325°F with chestnuts, jujubes, carrots |
| `galbi-finish` | Reduce, rice cakes, adjust and serve |
| `cauliflower-alfredo-sauce` | Cauliflower Alfredo with whole milk |
| `seared-chicken` | 500 g seared, sliced chicken |
| `alfredo-pasta` | 400 g fettuccine tossed with the sauce |
| `torn-tofu-fry` | 450 g firm tofu torn by hand and pan-fried golden |
| `scallion-garlic-fry` | 大葱 and garlic fried first and set aside |
| `congshao-sauce` | Light and dark soy, sugar and oyster sauce for 葱烧 |
| `congshao-braise` | Simmer tofu in the sauce, thicken, add leek greens |

Dumplings and 葱烧豆腐 come in both languages; the rest are English only for now.

## Make a new recipe from parts

Example: the same dumpling skin with a new pork and cabbage filling.

1. Copy `components/en/_template.tex` to `components/en/pork-cabbage-filling.tex` and fill it in:

```latex
\ComponentTitle{Filling}
\ComponentShopping{
  \item \amt{300 g} ground pork
  \item \amt{400 g} napa cabbage
}
\ComponentSteps{
  \item Salt \amt{400 g chopped cabbage} and squeeze it dry.
  \item Mix with \amt{300 g ground pork} ...
}
```

2. Copy `recipes/_template.tex` to `recipes/pork-cabbage-dumplings.tex`:

```latex
\documentclass{article}
\usepackage{recipe}
\SetRecipeLanguage{en}
\LoadComponent{dumpling-dough, pork-cabbage-filling, dumpling-wrappers, dumpling-fold, dumpling-boil}
\begin{document}
\RecipeTitle{Pork and Cabbage Dumplings}{makes 48}
\ShoppingList
\Component{dumpling-dough}
\Component{pork-cabbage-filling}
\Component{dumpling-wrappers}
\Component{dumpling-fold}
\Component{dumpling-boil}
\TipsList
\end{document}
```

3. Build it: `sh build.sh recipes/pork-cabbage-dumplings.tex` (or `sh build.sh` for all). The PDF lands in `pdf/`.

(The amounts above only show the format; they aren't a tested recipe.)

## Commands

- `\amt{170 g pear}`: a highlighted amount. Use it for every number in a step.
- `\LoadComponent{a, b, c}` (preamble): loads parts. The shopping list follows this order.
- `\Component{name}`: a numbered section with that part's steps. `\Component[New title]{name}` renames the section.
- `\Section{Prep}` + `\StepsOf{name}`: several parts, or extra steps, under one heading.
- `\LocalSteps{\item Heat the oven to \amt{325°F}.}`: steps that belong to this recipe only.
- `\ExtraShopping{\item ...}`, `\ExtraTips{\item ...}`: lines for this recipe only.
- `\RecipePhoto{file.jpg}`, `\Credit{...}`, `\TipsList`, `\ShoppingList`.

Steps number on through the whole recipe (1, 2, 3 … across sections) on their own.

## Setup

Needs XeLaTeX (TeX Live or MacTeX). It uses the Inter font if installed (else Helvetica Neue, else Latin Modern Sans)
and WenQuanYi Zen Hei for Chinese (else PingFang SC or Noto Sans CJK SC), so it builds on a Mac too.
Overleaf works as well: upload the folder, set the compiler to XeLaTeX, and compile a file in `recipes/`.
For Overleaf, set the main file's folder so `recipe.sty` and `components/` are found from the project root.
